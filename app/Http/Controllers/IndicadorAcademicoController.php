<?php
namespace App\Http\Controllers;
use App\Models\{Curso, OfertaCurso, OfertaDisciplina, Docente, Semestre};
use Illuminate\Http\Request;
class IndicadorAcademicoController extends Controller
{
    public function rap() {
        // Considera somente ofertas em andamento e docentes distintos vinculados.
        $ofertas = OfertaCurso::where('situacao','Em andamento')->with('ofertasDisciplinas')->get()->groupBy('curso_id');
        $linhas = Curso::orderBy('nome')->get()->map(function ($curso) use ($ofertas) {
            $grupo = $ofertas->get($curso->id, collect());
            $alunos = $grupo->isEmpty() || $grupo->contains(fn($o) => $o->quantidade_alunos === null) ? null : $grupo->sum('quantidade_alunos');
            $docentes = $grupo->flatMap(fn($o) => $o->ofertasDisciplinas)->pluck('docente_id')->filter()->unique()->count();
            return ['curso'=>$curso->nome,'alunos'=>$alunos,'docentes'=>$docentes,'rap'=>$alunos !== null && $docentes > 0 ? $alunos/$docentes : null];
        });
        return view('indicadores.rap', compact('linhas'));
    }
    public function alunos(Request $request) {
        $f = $request->validate([
            'docente_id'=>'nullable|required_with:de,ate|exists:docentes,id',
            'de'=>'nullable|required_with:docente_id,ate|regex:/^\d{4}\.[12]$/|exists:semestres,identificador',
            'ate'=>'nullable|required_with:docente_id,de|regex:/^\d{4}\.[12]$/|exists:semestres,identificador',
        ]);
        $docentes = Docente::orderBy('nome')->get();
        $periodos = Semestre::orderBy('identificador')->pluck('identificador');
        $docente = $docentes->firstWhere('id', $f['docente_id'] ?? null);
        $linhas = []; $erro = null;
        if ($docente) {
            $de = $f['de']; $ate = $f['ate'];
            if ($de > $ate) { $erro = 'O semestre inicial deve ser anterior ou igual ao final.'; }
            else {
                // Soma matrículas por oferta, sem presumir que sejam alunos distintos.
                $ofertas = OfertaDisciplina::with('semestre')->where('docente_id',$docente->id)->whereHas('semestre',fn($q)=>$q->whereBetween('identificador',[$de,$ate]))->get()->groupBy(fn($o)=>$o->semestre->identificador);
                $numero = fn($s)=>(int)substr($s,0,4)*2+(int)substr($s,-1);
                for ($n=$numero($de);$n<=$numero($ate);$n++) {
                    $s=intdiv($n-1,2).'.'.(($n-1)%2+1);
                    $g=$ofertas->get($s,collect());
                    $linhas[$s]=['disciplinas'=>$g->count(),'alunos'=>$g->sum('quantidade_alunos'),'pendentes'=>$g->filter(fn($o)=>$o->quantidade_alunos===null)->count()];
                }
            }
        }
        $totais=[]; foreach(['disciplinas','alunos','pendentes'] as $k) $totais[$k]=array_sum(array_column($linhas,$k));
        return view('indicadores.alunos',compact('f','docentes','periodos','docente','linhas','erro','totais'));
    }
}
