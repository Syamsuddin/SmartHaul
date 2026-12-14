<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

// Sumber: docs/07_DATA_MODEL.md § Relawan (F-01). Data pribadi: docs/21.
return new class extends Migration
{
    public function up(): void
    {
        Schema::create('relawan', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_pertama_id')->nullable()->constrained('haul')->nullOnDelete();
            $t->foreignUuid('pengguna_id')->nullable()->constrained('pengguna')->nullOnDelete();
            $t->foreignUuid('organisasi_id')->nullable()->constrained('organisasi')->nullOnDelete();
            $t->string('nama_lengkap', 150);
            $t->binary('nik')->nullable();
            $t->char('nik_hash', 64)->nullable()->unique();
            $t->string('tempat_lahir', 100)->nullable();
            $t->date('tanggal_lahir')->nullable();
            $t->char('jenis_kelamin', 1)->nullable();
            $t->string('golongan_darah', 2)->nullable();
            $t->text('alamat')->nullable();
            $t->string('hp', 30)->nullable();
            $t->string('pekerjaan', 100)->nullable();
            $t->foreignUuid('ref_kecamatan_id')->nullable()->constrained('ref_kecamatan')->nullOnDelete();
            $t->foreignUuid('ref_desa_kelurahan_id')->nullable()->constrained('ref_desa_kelurahan')->nullOnDelete();
            $t->string('divisi', 100)->nullable();
            $t->jsonb('keahlian')->default('[]');
            $t->string('pas_foto_path')->nullable();
            $t->string('foto_ktp_path')->nullable();
            $t->char('qr_token', 32)->unique();
            $t->string('status_keanggotaan', 20)->default('calon');
            $t->timestampTz('persetujuan_at')->nullable();
            $t->foreignUuid('verifikasi_oleh')->nullable()->constrained('pengguna')->nullOnDelete();
            $t->timestampTz('verifikasi_at')->nullable();
            $t->text('catatan_verifikasi')->nullable();
            $t->timestampsTz();
            $t->index('nama_lengkap');
            $t->index('status_keanggotaan');
        });
        DB::statement("ALTER TABLE relawan ADD CONSTRAINT relawan_jk_check CHECK (jenis_kelamin IS NULL OR jenis_kelamin IN ('L','P'))");
        DB::statement("ALTER TABLE relawan ADD CONSTRAINT relawan_goldar_check CHECK (golongan_darah IS NULL OR golongan_darah IN ('A','B','AB','O','-'))");
        DB::statement("ALTER TABLE relawan ADD CONSTRAINT relawan_status_check CHECK (status_keanggotaan IN ('calon','aktif','nonaktif','ditolak'))");
        DB::statement('ALTER TABLE pengguna ADD CONSTRAINT pengguna_relawan_id_foreign FOREIGN KEY (relawan_id) REFERENCES relawan(id) ON DELETE SET NULL');

        Schema::create('penugasan', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('relawan_id')->constrained('relawan')->restrictOnDelete();
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->foreignUuid('posko_id')->nullable()->constrained('posko')->nullOnDelete();
            $t->foreignUuid('subposko_id')->nullable()->constrained('subposko')->nullOnDelete();
            $t->string('peran_lapangan', 100)->nullable();
            $t->string('tugas')->nullable();
            $t->timestampTz('shift_mulai')->nullable();
            $t->timestampTz('shift_selesai')->nullable();
            $t->date('tanggal_mulai')->nullable();
            $t->date('tanggal_selesai')->nullable();
            $t->string('status', 20)->default('aktif');
            $t->timestampTz('checkin_at')->nullable();
            $t->uuid('checkin_client_uuid')->nullable()->unique();
            $t->uuid('laporan_id')->nullable(); // FK ditambahkan di migrasi laporan
            $t->timestampsTz();
            $t->index('relawan_id');
            $t->index('posko_id');
        });
        DB::statement('ALTER TABLE penugasan ADD COLUMN checkin_geom geometry(Point,4326) NULL');
        DB::statement('ALTER TABLE penugasan ADD CONSTRAINT penugasan_lokasi_check CHECK (posko_id IS NOT NULL OR subposko_id IS NOT NULL)');
        DB::statement("ALTER TABLE penugasan ADD CONSTRAINT penugasan_status_check CHECK (status IN ('aktif','selesai','dibatalkan'))");
        // Satu relawan tidak boleh punya dua penugasan aktif pada periode tanggal yang beririsan (docs/07).
        DB::statement("ALTER TABLE penugasan ADD CONSTRAINT penugasan_tanpa_irisan EXCLUDE USING gist (relawan_id WITH =, daterange(COALESCE(tanggal_mulai, '-infinity'::date), COALESCE(tanggal_selesai, 'infinity'::date), '[]') WITH &&) WHERE (status = 'aktif')");
    }

    public function down(): void
    {
        Schema::dropIfExists('penugasan');
        DB::statement('ALTER TABLE pengguna DROP CONSTRAINT IF EXISTS pengguna_relawan_id_foreign');
        Schema::dropIfExists('relawan');
    }
};
