<?php

namespace App\Http\Controllers;

use App\Models\{Docente, OfertaDisciplina, Semestre};
use Illuminate\Http\Request;

class CargaDocenteSemestreController extends Controller
{
    public function index(Request $request)
    {
        $f = $request->validate([
            'docente_id' => 'nullable|required_with:de,ate|exists:docentes,id',
            'de' => 'nullable|required_with:docente_id,ate|regex:/^\d{4}\.[12]$/|exists:semestres,identificador',
            'ate' => 'nullable|required_with:docente_id,de|regex:/^\d{4}\.[12]$/|exists:semestres,identificador',
        ]);
        $docentes = Docente::orderBy('nome')->get();
        $periodos = Semestre::orderBy('identificador')->pluck('identificador');
        $docente = $docentes->firstWhere('id', $f['docente_id'] ?? null);
        $linhas = [];
        $erro = null;
        if ($docente) {
            $de = $f['de'];
            $ate = $f['ate'];
            if ($de > $ate) {
                $erro = 'O semestre inicial deve ser anterior ou igual ao final.';
            } else {
                // Inclui todas as ofertas de disciplinas do docente, considerando o docente responsável pela oferta, e não pelo cadastro original da disciplina.
                $ofertas = OfertaDisciplina::with(['disciplina', 'semestre'])
                    ->where('docente_id', $docente->id)
                    ->whereHas('semestre', fn ($q) => $q->whereBetween('identificador', [$de, $ate]))
                    ->get()->groupBy(fn ($o) => $o->semestre->identificador);
                // Gera todos os semestres do intervalo, inclusive aqueles sem ofertas.
                $numero = fn ($s) => (int) substr($s, 0, 4) * 2 + (int) substr($s, -1);
                for ($n = $numero($de); $n <= $numero($ate); $n++) {
                    $s = intdiv($n - 1, 2).'.'.(($n - 1) % 2 + 1);
                    $r = ['presencial' => 0, 'ead' => 0, 'outros' => 0, 'total' => 0, 'quantidade' => 0];
                    foreach ($ofertas->get($s, collect()) as $o) {
                        $tipo = strtoupper(trim((string) $o->disciplina?->tipo));
                        $ch = $o->carga_horaria_prevista;
                        $chave = $tipo === 'PRESENCIAL' ? 'presencial' : ($tipo === 'EAD' ? 'ead' : 'outros');
                        $r[$chave] += $ch;
                        $r['total'] += $ch;
                        $r['quantidade']++;
                    }
                    $linhas[$s] = $r;
                }
            }
        }
        $totais = [];
        foreach (['presencial', 'ead', 'outros', 'total'] as $k) {
            $totais[$k] = array_sum(array_column($linhas, $k));
        }
        return view('extratos.carga-docente-semestre', compact('docentes', 'periodos', 'docente', 'linhas', 'totais', 'f', 'erro'));
    }
}
