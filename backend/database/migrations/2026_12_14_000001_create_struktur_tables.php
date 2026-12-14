<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

// Sumber: docs/07_DATA_MODEL.md § Struktur & akun (F-16) dan § Konvensi umum.
return new class extends Migration
{
    public function up(): void
    {
        DB::statement('CREATE EXTENSION IF NOT EXISTS postgis');
        DB::statement('CREATE EXTENSION IF NOT EXISTS btree_gist');
        DB::statement('CREATE EXTENSION IF NOT EXISTS pgcrypto');

        Schema::create('haul', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->integer('ke')->unique();
            $t->string('nama');
            $t->date('tanggal_puncak')->nullable();
            $t->string('status', 20)->default('persiapan');
            $t->string('fase_aktif', 20)->nullable();
            $t->timestampsTz();
        });
        DB::statement("ALTER TABLE haul ADD CONSTRAINT haul_status_check CHECK (status IN ('persiapan','aktif','selesai'))");
        DB::statement("ALTER TABLE haul ADD CONSTRAINT haul_fase_check CHECK (fase_aktif IS NULL OR fase_aktif IN ('kedatangan','kepulangan'))");
        DB::statement("CREATE UNIQUE INDEX haul_satu_aktif ON haul (status) WHERE status = 'aktif'");

        Schema::create('organisasi', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->string('nama');
            $t->string('jenis', 20);
            $t->string('kontak_hp', 30)->nullable();
            $t->boolean('aktif')->default(true);
            $t->timestampsTz();
        });
        DB::statement("ALTER TABLE organisasi ADD CONSTRAINT organisasi_jenis_check CHECK (jenis IN ('mitra','kontingen'))");

        Schema::create('zona_koordinasi', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('haul_id')->constrained('haul')->restrictOnDelete();
            $t->integer('nomor');
            $t->string('nama');
            $t->string('frekuensi_radio', 50)->nullable();
            $t->text('area')->nullable();
            $t->text('keterangan')->nullable();
            $t->integer('id_lama')->nullable();
            $t->timestampsTz();
            $t->unique(['haul_id', 'nomor']);
        });

        Schema::create('posko', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('zona_koordinasi_id')->constrained('zona_koordinasi')->restrictOnDelete();
            $t->integer('nomor')->nullable();
            $t->string('nama');
            $t->decimal('lat', 10, 8)->nullable();
            $t->decimal('lng', 11, 8)->nullable();
            $t->string('frekuensi_radio', 50)->nullable();
            $t->text('keterangan')->nullable();
            $t->boolean('aktif')->default(true);
            $t->integer('id_lama')->nullable()->unique();
            $t->timestampsTz();
            // Data Tim Induk: 9 pasangan (zona, nomor) dipakai lebih dari satu posko
            // (mis. SEKUMPUL RAYA BERSATU H & I sama-sama nomor 56) -> indeks biasa, bukan unik.
            $t->index(['zona_koordinasi_id', 'nomor']);
        });
        DB::statement('ALTER TABLE posko ADD COLUMN geom geometry(Point,4326) NOT NULL');
        DB::statement('CREATE INDEX posko_geom_gist ON posko USING GIST (geom)');

        Schema::create('ref_kecamatan', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->string('kode', 30)->unique();
            $t->string('nama');
            $t->timestampsTz();
        });

        Schema::create('ref_desa_kelurahan', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('ref_kecamatan_id')->constrained('ref_kecamatan')->restrictOnDelete();
            $t->string('kode', 30)->unique();
            $t->string('nama');
            $t->timestampsTz();
        });

        Schema::create('subposko', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('posko_id')->constrained('posko')->restrictOnDelete();
            $t->foreignUuid('zona_koordinasi_id')->nullable()->constrained('zona_koordinasi')->nullOnDelete();
            $t->integer('nomor')->nullable();
            $t->string('nama');
            $t->string('lokasi')->nullable();
            $t->decimal('lat', 10, 8)->nullable();
            $t->decimal('lng', 11, 8)->nullable();
            $t->string('frekuensi_radio', 50)->nullable();
            $t->string('lingkup', 100)->nullable();
            $t->boolean('luar_daerah')->default(false);
            $t->boolean('is_posko_terluar')->default(false);
            $t->boolean('boleh_perempuan')->default(false);
            $t->foreignUuid('ref_kecamatan_id')->nullable()->constrained('ref_kecamatan')->nullOnDelete();
            $t->string('kecamatan_manual', 150)->nullable();
            $t->foreignUuid('ref_desa_kelurahan_id')->nullable()->constrained('ref_desa_kelurahan')->nullOnDelete();
            $t->string('kelurahan_manual', 150)->nullable();
            $t->string('ref_wilayah_kode', 30)->nullable();
            $t->text('keterangan')->nullable();
            $t->boolean('aktif')->default(true);
            $t->integer('id_lama')->nullable()->unique();
            $t->timestampsTz();
            $t->index(['posko_id', 'nomor']);
        });
        DB::statement('ALTER TABLE subposko ADD COLUMN geom geometry(Point,4326) NULL');
        DB::statement('CREATE INDEX subposko_geom_gist ON subposko USING GIST (geom)');

        Schema::create('pengguna', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->string('nama');
            $t->string('username', 50)->unique();
            $t->string('email', 150)->nullable()->unique();
            $t->string('hp', 30)->nullable();
            $t->string('password');
            $t->string('peran', 20);
            $t->jsonb('modul')->default('[]');
            $t->foreignUuid('organisasi_id')->nullable()->constrained('organisasi')->nullOnDelete();
            $t->foreignUuid('zona_koordinasi_id')->nullable()->constrained('zona_koordinasi')->nullOnDelete();
            $t->uuid('relawan_id')->nullable(); // FK ditambahkan di migrasi relawan
            $t->boolean('aktif')->default(true);
            $t->timestampTz('last_login_at')->nullable();
            $t->timestampsTz();
        });
        DB::statement("ALTER TABLE pengguna ADD CONSTRAINT pengguna_peran_check CHECK (peran IN ('admin','koordinator','petugas','relawan'))");
        DB::statement("ALTER TABLE pengguna ADD CONSTRAINT pengguna_koordinator_lingkup_check CHECK (peran <> 'koordinator' OR ((organisasi_id IS NULL) <> (zona_koordinasi_id IS NULL)))");
        DB::statement("ALTER TABLE pengguna ADD CONSTRAINT pengguna_petugas_modul_check CHECK (peran <> 'petugas' OR jsonb_array_length(modul) > 0)");

        Schema::create('log_audit', function (Blueprint $t) {
            $t->uuid('id')->primary()->default(DB::raw('gen_random_uuid()'));
            $t->foreignUuid('pengguna_id')->nullable()->constrained('pengguna')->nullOnDelete();
            $t->string('aksi', 60);
            $t->string('entitas', 60);
            $t->uuid('entitas_id')->nullable();
            $t->jsonb('perubahan')->nullable();
            $t->ipAddress('ip')->nullable();
            $t->timestampTz('created_at')->useCurrent();
            $t->index(['entitas', 'entitas_id']);
            $t->index('created_at');
        });
    }

    public function down(): void
    {
        foreach (['log_audit', 'pengguna', 'subposko', 'ref_desa_kelurahan', 'ref_kecamatan', 'posko', 'zona_koordinasi', 'organisasi', 'haul'] as $tabel) {
            Schema::dropIfExists($tabel);
        }
    }
};
