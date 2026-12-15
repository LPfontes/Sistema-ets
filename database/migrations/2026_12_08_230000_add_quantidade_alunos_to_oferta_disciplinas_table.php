<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::table('oferta_disciplinas', function (Blueprint $table) {
            // NULL diferencia quantidade desconhecida de zero alunos.
            $table->unsignedInteger('quantidade_alunos')->nullable();
        });
    }

    public function down(): void
    {
        Schema::table('oferta_disciplinas', function (Blueprint $table) {
            $table->dropColumn('quantidade_alunos');
        });
    }
};
