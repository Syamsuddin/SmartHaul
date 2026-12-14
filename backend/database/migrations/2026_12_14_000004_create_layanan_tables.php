<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

// Sumber: docs/07_DATA_MODEL.md § Logistik, dapur, layanan (F-02, F-04, F-07, F-08, F-09).
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('barang', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->foreignUuid('organisasi_id')->nullable()->constrained('organisasi')->nullOnDelete();
            $t->string('nama');
            $t->string('kategori', 100)->nullable();
            $t->string('satuan', 30);
            $t->decimal('kebutuhan', 14, 2)->nullable();
            $t->decimal('ambang_min', 14, 2)->nullable();
            $t->decimal('stok_cache', 14, 2)->default(0);
            $t->timestampTz('cache_at')->nullable();
            $t->timestampTz('notifikasi_ambang_at')->nullable();
            $t->boolean('aktif')->default(true);
            $t->timestampsTz();
            $t->unique(['haul_id', 'organisasi_id', 'nama']);
        });

        Schema::create('mutasi_logistik', function (Blueprint $t) {
            $t->uuid('id')->primary();
            $t->foreignUuid('barang_id')->constrained('barang')->restrictOnDelete();
            $t->string('arah', 10);
            $t->decimal('jumlah', 14, 2);
            $t->string('sumber_donatur')->nullable();
            $t->string('tujuan')->nullable();
            $t->uuid('client_uuid')->unique();
            $t->timestampTz('waktu');
            $t->foreignUuid('pengguna_id')->constrained('pengguna')->restrictOnDelete();
            $t->timestampTz('created_at')->useCurrent();
            $t->index(['barang_id', 'waktu']);
        });
        DB::statement("ALTER TABLE mutasi_logistik ADD CONSTRAINT mutasi_logistik_arah_check CHECK (arah IN ('masuk','keluar'))");
        DB::statement('ALTER TABLE mutasi_logistik ADD CONSTRAINT mutasi_logistik_jumlah_check CHECK (jumlah > 0)');

        Schema::create('dapur', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->foreignUuid('organisasi_id')->nullable()->constrained('organisasi')->nullOnDelete();
            $t->string('nama');
            $t->integer('kapasitas_porsi')->default(0);
            $t->string('jam_buka', 50)->nullable();
            $t->boolean('aktif')->default(true);
            $t->timestampsTz();
        });
        DB::statement('ALTER TABLE dapur ADD COLUMN geom geometry(Point,4326) NULL');

        Schema::create('produksi_dapur', function (Blueprint $t) {
            $t->uuid('id')->primary();
            $t->foreignUuid('dapur_id')->constrained('dapur')->restrictOnDelete();
            $t->integer('porsi_masak')->default(0);
            $t->integer('porsi_salur')->default(0);
            $t->uuid('client_uuid')->unique();
            $t->timestampTz('waktu');
            $t->foreignUuid('pengguna_id')->constrained('pengguna')->restrictOnDelete();
            $t->timestampTz('created_at')->useCurrent();
            $t->index(['dapur_id', 'waktu']);
        });
        DB::statement('ALTER TABLE produksi_dapur ADD CONSTRAINT produksi_dapur_nonneg_check CHECK (porsi_masak >= 0 AND porsi_salur >= 0)');

        Schema::create('posko_kesehatan', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->foreignUuid('organisasi_id')->nullable()->constrained('organisasi')->nullOnDelete();
            $t->string('nama');
            $t->integer('nakes')->default(0);
            $t->integer('ambulans')->default(0);
            $t->string('id_tim_induk', 50)->nullable();
            $t->boolean('aktif')->default(true);
            $t->timestampsTz();
        });
        DB::statement('ALTER TABLE posko_kesehatan ADD COLUMN geom geometry(Point,4326) NOT NULL');
        DB::statement('CREATE INDEX posko_kesehatan_geom_gist ON posko_kesehatan USING GIST (geom)');

        Schema::create('kunjungan_kesehatan', function (Blueprint $t) {
            $t->uuid('id')->primary();
            $t->foreignUuid('posko_kesehatan_id')->constrained('posko_kesehatan')->restrictOnDelete();
            $t->timestampTz('jam');
            $t->integer('jumlah')->default(0);
            $t->string('kategori_keluhan', 100)->nullable();
            $t->integer('dirujuk')->default(0);
            $t->uuid('client_uuid')->unique();
            $t->foreignUuid('pengguna_id')->constrained('pengguna')->restrictOnDelete();
            $t->timestampTz('created_at')->useCurrent();
            $t->index(['posko_kesehatan_id', 'jam']);
        });

        Schema::create('penginapan', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->foreignUuid('zona_koordinasi_id')->nullable()->constrained('zona_koordinasi')->nullOnDelete();
            $t->string('nama');
            $t->decimal('lat', 10, 8)->nullable();
            $t->decimal('lng', 11, 8)->nullable();
            $t->integer('kapasitas')->nullable();
            $t->string('kategori', 50)->nullable();
            $t->string('kontak', 100)->nullable();
            $t->string('status', 20)->default('tersedia');
            $t->boolean('aktif')->default(true);
            $t->integer('id_lama')->nullable();
            $t->timestampsTz();
        });
        DB::statement('ALTER TABLE penginapan ADD COLUMN geom geometry(Point,4326) NOT NULL');
        DB::statement('CREATE INDEX penginapan_geom_gist ON penginapan USING GIST (geom)');
        DB::statement("ALTER TABLE penginapan ADD CONSTRAINT penginapan_status_check CHECK (status IN ('tersedia','penuh','tutup'))");

        Schema::create('fasilitas_kebersihan', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->string('jenis', 20);
            $t->string('nama');
            $t->string('kondisi', 20)->default('baik');
            $t->timestampTz('diperbarui_at')->nullable();
            $t->foreignUuid('diperbarui_oleh')->nullable()->constrained('pengguna')->nullOnDelete();
            $t->boolean('aktif')->default(true);
            $t->timestampsTz();
        });
        DB::statement('ALTER TABLE fasilitas_kebersihan ADD COLUMN geom geometry(Point,4326) NOT NULL');
        DB::statement('CREATE INDEX fasilitas_kebersihan_geom_gist ON fasilitas_kebersihan USING GIST (geom)');
        DB::statement("ALTER TABLE fasilitas_kebersihan ADD CONSTRAINT fasilitas_jenis_check CHECK (jenis IN ('toilet','air_wudhu','tps'))");
        DB::statement("ALTER TABLE fasilitas_kebersihan ADD CONSTRAINT fasilitas_kondisi_check CHECK (kondisi IN ('baik','perlu_perhatian','rusak','penuh'))");

        Schema::create('kondisi_fasilitas', function (Blueprint $t) {
            $t->uuid('id')->primary();
            $t->foreignUuid('fasilitas_id')->constrained('fasilitas_kebersihan')->cascadeOnDelete();
            $t->string('kondisi', 20);
            $t->text('catatan')->nullable();
            $t->uuid('client_uuid')->unique();
            $t->timestampTz('waktu');
            $t->foreignUuid('pengguna_id')->constrained('pengguna')->restrictOnDelete();
            $t->timestampTz('created_at')->useCurrent();
        });
        DB::statement("ALTER TABLE kondisi_fasilitas ADD CONSTRAINT kondisi_fasilitas_check CHECK (kondisi IN ('baik','perlu_perhatian','rusak','penuh'))");
    }

    public function down(): void
    {
        foreach (['kondisi_fasilitas', 'fasilitas_kebersihan', 'penginapan', 'kunjungan_kesehatan', 'posko_kesehatan', 'produksi_dapur', 'dapur', 'mutasi_logistik', 'barang'] as $tabel) {
            Schema::dropIfExists($tabel);
        }
    }
};
