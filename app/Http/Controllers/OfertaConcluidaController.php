<?php
namespace App\Http\Controllers;
use App\Models\{Curso, OfertaCurso, Semestre};
use App\Services\ControleCargaHoraria;
use Illuminate\Http\Request;
class OfertaConcluidaController extends Controller
{
    // Consulta somente ofertas integralizadas, usando a regra existente do sistema.
    public function index(Request $request)
    {
        $f = $request->validate(['curso_id'=>'nullable|exists:cursos,id','de'=>'nullable|exists:semestres,identificador','ate'=>'nullable|exists:semestres,identificador']);
        $cursos = Curso::orderBy('nome')->get();
        $periodos = Semestre::orderBy('identificador')->pluck('identificador');
        $q = OfertaCurso::where('situacao','Concluída')->with(['curso','semestre','semestreFinal','ofertasDisciplinas']);
        if (!empty($f['curso_id'])) $q->where('curso_id',$f['curso_id']);
        if (!empty($f['de'])) $q->whereHas('semestreFinal',fn($s)=>$s->where('identificador','>=',$f['de']));
        if (!empty($f['ate'])) $q->whereHas('semestreFinal',fn($s)=>$s->where('identificador','<=',$f['ate']));
        $erro = !empty($f['de']) && !empty($f['ate']) && $f['de'] > $f['ate'];
        $linhas = $erro ? collect() : $q->get()->map(fn($o)=>['oferta'=>$o,'ch'=>ControleCargaHoraria::oferta($o)])->filter(fn($l)=>$l['ch']['situacao']==='CH concluída');
        return view('ofertas_concluidas.index',compact('linhas','cursos','periodos','f','erro'));
    }
    public function show(OfertaCurso $oferta)
    {
        $oferta->load(['curso.modulos','semestre','semestreFinal','ofertasDisciplinas.disciplina.modulo','ofertasDisciplinas.semestre','ofertasDisciplinas.docente']);
        $ch = ControleCargaHoraria::oferta($oferta);
        abort_unless($oferta->situacao==='Concluída' && $ch['situacao']==='CH concluída',404);
        $linhas = $oferta->ofertasDisciplinas;
        // Agrupa pelo período efetivo da oferta, não pelo semestre curricular.
        $grupos = $linhas->groupBy(fn($d)=>$d->semestre?->identificador ?? 'Sem período')->sortKeys();
        $docentes = $linhas->groupBy(fn($d)=>$d->docente_id ?? 'sem-docente');
        return view('ofertas_concluidas.show',compact('oferta','ch','linhas','grupos','docentes'));
    }
}
