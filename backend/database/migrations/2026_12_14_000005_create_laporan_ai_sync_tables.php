<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

// Sumber: docs/07_DATA_MODEL.md § Laporan & AI (F-06, F-12…F-15) dan § Sinkronisasi (F-17).
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('pesan_wa', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->string('wa_msg_id', 120)->unique();
            $t->string('dari_hp', 30);
            $t->string('nama_profil', 150)->nullable();
            $t->text('isi');
            $t->string('media_path')->nullable();
            $t->timestampTz('diterima_at');
            $t->string('jenis', 20)->default('lainnya');
            $t->jsonb('draf_ai')->nullable();
            $t->decimal('keyakinan_ai', 4, 3)->nullable();
            $t->string('status', 30)->default('baru');
            $t->uuid('laporan_id')->nullable();
            $t->text('balasan')->nullable();
            $t->timestampTz('dibalas_at')->nullable();
            $t->timestampsTz();
        });
        DB::statement("ALTER TABLE pesan_wa ADD CONSTRAINT pesan_wa_jenis_check CHECK (jenis IN ('laporan','tanya','lainnya'))");
        DB::statement("ALTER TABLE pesan_wa ADD CONSTRAINT pesan_wa_status_check CHECK (status IN ('baru','draf_siap','dijadikan_laporan','diarsipkan','tanya_dijawab'))");

        Schema::create('laporan', function (Blueprint $t) {
            $t->uuid('id')->primary();
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->string('jenis', 20);
            $t->string('prioritas', 10)->default('normal');
            $t->string('status', 20)->default('baru');
            $t->string('lokasi_teks')->nullable();
            $t->foreignUuid('posko_id')->nullable()->constrained('posko')->nullOnDelete();
            $t->text('deskripsi');
            $t->string('sumber', 10)->default('aplikasi');
            $t->string('pelapor_nama', 150)->nullable();
            $t->string('pelapor_hp', 30)->nullable();
            $t->jsonb('data_anak')->nullable();
            $t->timestampTz('data_anak_dihapus_at')->nullable();
            $t->string('foto_path')->nullable();
            $t->foreignUuid('relawan_id')->nullable()->constrained('relawan')->nullOnDelete();
            $t->foreignUuid('pesan_wa_id')->nullable()->constrained('pesan_wa')->nullOnDelete();
            $t->foreignUuid('dibuat_oleh')->nullable()->constrained('pengguna')->nullOnDelete();
            $t->uuid('client_uuid')->unique();
            $t->timestampTz('dibuat_at');
            $t->timestampTz('ditugaskan_at')->nullable();
            $t->timestampTz('ditangani_at')->nullable();
            $t->timestampTz('selesai_at')->nullable();
            $t->text('catatan')->nullable();
            $t->timestampsTz();
            $t->softDeletesTz();
            $t->index(['haul_id', 'status', 'prioritas']);
            $t->index('dibuat_at');
        });
        DB::statement('ALTER TABLE laporan ADD COLUMN geom geometry(Point,4326) NULL');
        DB::statement("ALTER TABLE laporan ADD CONSTRAINT laporan_jenis_check CHECK (jenis IN ('anak_hilang','barang_hilang','medis','insiden','kemacetan','lainnya'))");
        DB::statement("ALTER TABLE laporan ADD CONSTRAINT laporan_prioritas_check CHECK (prioritas IN ('darurat','tinggi','normal','rendah'))");
        DB::statement("ALTER TABLE laporan ADD CONSTRAINT laporan_status_check CHECK (status IN ('baru','ditugaskan','ditangani','selesai','diarsipkan'))");
        DB::statement("ALTER TABLE laporan ADD CONSTRAINT laporan_sumber_check CHECK (sumber IN ('aplikasi','wa','telepon','langsung'))");
        DB::statement('ALTER TABLE pesan_wa ADD CONSTRAINT pesan_wa_laporan_id_foreign FOREIGN KEY (laporan_id) REFERENCES laporan(id) ON DELETE SET NULL');
        DB::statement('ALTER TABLE penugasan ADD CONSTRAINT penugasan_laporan_id_foreign FOREIGN KEY (laporan_id) REFERENCES laporan(id) ON DELETE SET NULL');

        Schema::create('pengumuman', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->string('judul', 120);
            $t->text('isi');
            $t->string('sasaran', 20);
            $t->uuid('sasaran_id')->nullable();
            $t->string('status', 10)->default('draf');
            $t->timestampTz('terbit_at')->nullable();
            $t->foreignUuid('pengguna_id')->constrained('pengguna')->restrictOnDelete();
            $t->foreignUuid('konfirmasi_oleh')->nullable()->constrained('pengguna')->nullOnDelete();
            $t->timestampsTz();
            $t->index(['status', 'terbit_at']);
        });
        DB::statement("ALTER TABLE pengumuman ADD CONSTRAINT pengumuman_sasaran_check CHECK (sasaran IN ('publik','semua_petugas','zona_koordinasi','organisasi'))");
        DB::statement("ALTER TABLE pengumuman ADD CONSTRAINT pengumuman_status_check CHECK (status IN ('draf','terbit','dicabut'))");

        Schema::create('ringkasan_ai', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->string('lingkup', 20)->default('semua');
            $t->uuid('lingkup_id')->nullable();
            $t->timestampTz('periode_mulai')->nullable();
            $t->timestampTz('periode_selesai')->nullable();
            $t->text('isi')->nullable();
            $t->jsonb('rekomendasi')->default('[]');
            $t->string('status', 10)->default('antre');
            $t->foreignUuid('diminta_oleh')->nullable()->constrained('pengguna')->nullOnDelete();
            $t->timestampTz('dibuat_at')->useCurrent();
        });
        DB::statement("ALTER TABLE ringkasan_ai ADD CONSTRAINT ringkasan_ai_status_check CHECK (status IN ('antre','selesai','gagal'))");

        Schema::create('prediksi', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->string('objek', 100);
            $t->decimal('nilai', 14, 2);
            $t->decimal('rentang_bawah', 14, 2)->nullable();
            $t->decimal('rentang_atas', 14, 2)->nullable();
            $t->string('metode', 50);
            $t->text('penjelasan_ai')->nullable();
            $t->timestampTz('dihitung_at')->useCurrent();
            $t->unique(['haul_id', 'objek']);
        });

        Schema::create('data_historis', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->string('metrik', 100);
            $t->uuid('objek_id')->nullable();
            $t->decimal('nilai', 14, 2);
            $t->string('sumber')->nullable();
            $t->timestampsTz();
            $t->unique(['haul_id', 'metrik', 'objek_id']);
        });

        Schema::create('pemakaian_ai', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->string('fitur', 20);
            $t->string('model', 60)->nullable();
            $t->integer('token_masuk')->default(0);
            $t->integer('token_keluar')->default(0);
            $t->decimal('biaya_usd', 10, 5)->default(0);
            $t->timestampTz('waktu')->useCurrent();
            $t->index('waktu');
        });

        Schema::create('sync_perangkat', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->string('perangkat_id', 120)->unique();
            $t->foreignUuid('pengguna_id')->constrained('pengguna')->restrictOnDelete();
            $t->string('platform', 20)->nullable();
            $t->string('versi_app', 30)->nullable();
            $t->timestampTz('terakhir_push_at')->nullable();
            $t->timestampTz('terakhir_pull_at')->nullable();
            $t->integer('item_ditolak')->default(0);
            $t->timestampsTz();
        });

        Schema::create('sync_penolakan', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->string('perangkat_id', 120);
            $t->uuid('client_uuid');
            $t->string('jenis', 30);
            $t->string('kode_error', 40);
            $t->jsonb('payload')->nullable();
            $t->timestampTz('waktu')->useCurrent();
            $t->index('waktu');
        });
    }

    public function down(): void
    {
        DB::statement('ALTER TABLE penugasan DROP CONSTRAINT IF EXISTS penugasan_laporan_id_foreign');
        DB::statement('ALTER TABLE pesan_wa DROP CONSTRAINT IF EXISTS pesan_wa_laporan_id_foreign');
        foreach (['sync_penolakan', 'sync_perangkat', 'pemakaian_ai', 'data_historis', 'prediksi', 'ringkasan_ai', 'pengumuman', 'laporan', 'pesan_wa'] as $tabel) {
            Schema::dropIfExists($tabel);
        }
    }
};
