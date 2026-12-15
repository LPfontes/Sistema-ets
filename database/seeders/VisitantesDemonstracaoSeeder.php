<?php
namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

class VisitantesDemonstracaoSeeder extends Seeder
{
    public function run(): void
    {
        // Dados fictícios, destinados exclusivamente à demonstração local.
        if (app()->environment('production')) {
            throw new \RuntimeException('Execute apenas em ambiente de demonstração.');
        }
        DB::transaction(function () {
            $visitantes = [
                ['Ana Paula Silva', 'ana', 5],
                ['Carlos Henrique Santos', 'carlos', 3],
                ['Juliana Oliveira', 'juliana', 4],
                ['Pedro Almeida', 'pedro', 2],
            ];
            foreach ($visitantes as $i => [$nome, $apelido, $total]) {
                $email = $apelido . '@demo.example';
                // Não altera contas existentes nem duplica o histórico ao executar novamente.
                if (DB::table('users')->where('email', $email)->exists()) {
                    continue;
                }
                // Gera uma senha individual e aleatória para cada novo visitante.
                $senha = Str::random(20);
                $id = DB::table('users')->insertGetId([
                    'name' => $nome, 'email' => $email,
                    'password' => Hash::make($senha), 'perfil' => 'visitante',
                    'created_at' => now()->subDays(15), 'updated_at' => now(),
                ]);
                $this->command->info($email . " | Senha: " . $senha);
                for ($j = 0; $j < $total; $j++) {
                    $entrada = now()->subDays(2 + $j * 2 + $i)->setTime(8 + $i, 10 + $j * 5);
                    foreach (['login' => $entrada, 'logout' => $entrada->copy()->addMinutes(25 + $j * 10)] as $evento => $data) {
                        DB::table('acessos_usuarios')->insert([
                            'user_id' => $id, 'nome_usuario' => $nome, 'email_usuario' => $email,
                            'perfil' => 'visitante', 'evento' => $evento,
                            'ip' => '192.0.2.' . (10 + $i), 'created_at' => $data,
                        ]);
                    }
                }
            }
        });
    }
}
