<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

// Sumber: docs/07_DATA_MODEL.md § Lalu lintas & parkir (F-03, F-05).
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('zona_stiker', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->string('warna', 20);
            $t->string('nama');
            $t->jsonb('cakupan_asal')->default('[]');
            $t->string('dasar_resmi')->nullable();
            $t->timestampsTz();
            $t->unique(['haul_id', 'warna']);
        });
        DB::statement("ALTER TABLE zona_stiker ADD CONSTRAINT zona_stiker_warna_check CHECK (warna IN ('biru','merah','kuning','hijau','putih','lainnya'))");

        Schema::create('persimpangan', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->string('kode', 20)->unique();
            $t->string('nama');
            $t->boolean('gerbang_wilayah')->default(false);
            $t->boolean('aktif')->default(true);
            $t->timestampsTz();
        });
        DB::statement('ALTER TABLE persimpangan ADD COLUMN geom geometry(Point,4326) NOT NULL');
        DB::statement('CREATE INDEX persimpangan_geom_gist ON persimpangan USING GIST (geom)');

        Schema::create('jalur', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->string('kode', 20)->unique();
            $t->string('nama');
            $t->foreignUuid('p_awal_id')->constrained('persimpangan')->restrictOnDelete();
            $t->foreignUuid('p_akhir_id')->constrained('persimpangan')->restrictOnDelete();
            $t->integer('panjang_m')->nullable();
            $t->integer('lajur')->nullable();
            $t->boolean('aktif')->default(true);
            $t->timestampsTz();
        });
        DB::statement('ALTER TABLE jalur ADD COLUMN geom geometry(LineString,4326) NOT NULL');
        DB::statement('CREATE INDEX jalur_geom_gist ON jalur USING GIST (geom)');
        DB::statement('ALTER TABLE jalur ADD CONSTRAINT jalur_ujung_beda_check CHECK (p_awal_id <> p_akhir_id)');

        Schema::create('kondisi_jalur', function (Blueprint $t) {
            $t->uuid('id')->primary();
            $t->foreignUuid('jalur_id')->constrained('jalur')->cascadeOnDelete();
            $t->string('status', 20);
            $t->text('catatan')->nullable();
            $t->uuid('client_uuid')->unique();
            $t->timestampTz('waktu');
            $t->foreignUuid('pengguna_id')->constrained('pengguna')->restrictOnDelete();
            $t->timestampTz('created_at')->useCurrent();
            $t->index(['jalur_id', 'waktu']);
        });
        DB::statement("ALTER TABLE kondisi_jalur ADD CONSTRAINT kondisi_jalur_status_check CHECK (status IN ('lancar','padat','macet','ditutup'))");

        Schema::create('rute', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->string('kode', 30);
            $t->string('nama');
            $t->string('fase', 20);
            $t->foreignUuid('zona_stiker_id')->constrained('zona_stiker')->restrictOnDelete();
            $t->string('dasar_resmi')->nullable();
            $t->timestampTz('berlaku_mulai')->nullable();
            $t->timestampTz('berlaku_selesai')->nullable();
            $t->jsonb('kp_tujuan')->default('[]');
            $t->timestampsTz();
            $t->unique(['haul_id', 'kode']);
        });
        DB::statement("ALTER TABLE rute ADD CONSTRAINT rute_fase_check CHECK (fase IN ('kedatangan','kepulangan'))");

        Schema::create('rute_jalur', function (Blueprint $t) {
            $t->foreignUuid('rute_id')->constrained('rute')->cascadeOnDelete();
            $t->foreignUuid('jalur_id')->constrained('jalur')->restrictOnDelete();
            $t->integer('urutan');
            $t->string('arah', 12);
            $t->primary(['rute_id', 'urutan']);
            $t->unique(['rute_id', 'jalur_id']);
        });
        DB::statement("ALTER TABLE rute_jalur ADD CONSTRAINT rute_jalur_arah_check CHECK (arah IN ('searah','berlawanan'))");

        Schema::create('kantong_parkir', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->string('kode', 20);
            $t->string('nama');
            $t->foreignUuid('zona_stiker_id')->constrained('zona_stiker')->restrictOnDelete();
            $t->foreignUuid('persimpangan_akses_id')->nullable()->constrained('persimpangan')->nullOnDelete();
            $t->decimal('jarak_km', 5, 2)->nullable();
            $t->boolean('shuttle')->default(false);
            $t->string('id_tim_induk', 50)->nullable();
            $t->integer('kap_bus')->default(0);
            $t->integer('kap_r4')->default(0);
            $t->integer('kap_r2')->default(0);
            $t->integer('terisi_bus')->default(0);
            $t->integer('terisi_r4')->default(0);
            $t->integer('terisi_r2')->default(0);
            $t->timestampTz('cache_at')->nullable();
            $t->boolean('aktif')->default(true);
            $t->timestampsTz();
            $t->unique(['haul_id', 'kode']);
        });
        DB::statement('ALTER TABLE kantong_parkir ADD COLUMN geom geometry(Polygon,4326) NULL');
        DB::statement('ALTER TABLE kantong_parkir ADD COLUMN titik geometry(Point,4326) NOT NULL');
        DB::statement('CREATE INDEX kantong_parkir_titik_gist ON kantong_parkir USING GIST (titik)');

        Schema::create('mutasi_parkir', function (Blueprint $t) {
            $t->uuid('id')->primary();
            $t->foreignUuid('kantong_parkir_id')->constrained('kantong_parkir')->restrictOnDelete();
            $t->string('arah', 10);
            $t->string('jenis', 5);
            $t->integer('jumlah');
            $t->foreignUuid('zona_stiker_id')->nullable()->constrained('zona_stiker')->nullOnDelete();
            $t->string('fase', 20);
            $t->uuid('client_uuid')->unique();
            $t->timestampTz('waktu');
            $t->foreignUuid('pengguna_id')->constrained('pengguna')->restrictOnDelete();
            $t->timestampTz('created_at')->useCurrent();
            $t->index(['kantong_parkir_id', 'waktu']);
        });
        DB::statement("ALTER TABLE mutasi_parkir ADD CONSTRAINT mutasi_parkir_arah_check CHECK (arah IN ('masuk','keluar'))");
        DB::statement("ALTER TABLE mutasi_parkir ADD CONSTRAINT mutasi_parkir_jenis_check CHECK (jenis IN ('bus','r4','r2'))");
        DB::statement('ALTER TABLE mutasi_parkir ADD CONSTRAINT mutasi_parkir_jumlah_check CHECK (jumlah BETWEEN 1 AND 50)');
        DB::statement("ALTER TABLE mutasi_parkir ADD CONSTRAINT mutasi_parkir_fase_check CHECK (fase IN ('kedatangan','kepulangan'))");
    }

    public function down(): void
    {
        foreach (['mutasi_parkir', 'kantong_parkir', 'rute_jalur', 'rute', 'kondisi_jalur', 'jalur', 'persimpangan', 'zona_stiker'] as $tabel) {
            Schema::dropIfExists($tabel);
        }
    }
};
