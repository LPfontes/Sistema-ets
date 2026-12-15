<?php
namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class AdicionarOfertasConcluidas extends Command
{
    protected $signature = 'ets:mais-ofertas-concluidas';
    protected $description = 'Adiciona duas ofertas históricas concluídas aos dados fictícios';

    public function handle(): int
    {
        // Nunca alterar o banco original.
        if (!app()->environment('local') || DB::connection()->getDatabaseName() !== 'sistema_ets_demo') {
            $this->error('Use somente o banco sistema_ets_demo em ambiente local.');
            return self::FAILURE;
        }
        try {
            $resultado = DB::transaction(function () {
                $resultados = [];
                foreach ([['TEC-ENF-001','Técnico em Enfermagem',40,['2024.1','2024.2','2025.1','2025.2']],['TEC-ACL-004','Técnico em Análises Clínicas',35,['2024.2','2025.1','2025.2','2026.1']]] as [$codigo,$nome,$alunos,$destinos]) {
                $curso = DB::table('cursos')->where('codigo_estrutura',$codigo)->where('nome',$nome)->lockForUpdate()->first();
                if (!$curso) throw new \RuntimeException('Curso de demonstração não encontrado.');
                $inicio = DB::table('semestres')->where('identificador','2026.2')->value('id');
                $origem = DB::table('oferta_cursos')->where('curso_id',$curso->id)->where('semestre_id',$inicio)->where('situacao','Em andamento')->first();
                if (!$origem) throw new \RuntimeException('Oferta de demonstração em andamento não encontrada.');
                $linhas = DB::table('oferta_disciplinas as od')->join('semestres as s','s.id','=','od.semestre_id')->where('od.oferta_curso_id',$origem->id)->select('od.*','s.identificador')->get();
                $mapa = array_combine(['2026.2','2027.1','2027.2','2028.1'],$destinos);
                $regulares = DB::table('disciplinas')->where('curso_id',$curso->id)->where('categoria','Regular')->get();
                if ($linhas->sum('carga_horaria_prevista') != $curso->carga_horaria_total || $regulares->isEmpty() || $regulares->contains(fn($d)=>$linhas->where('disciplina_id',$d->id)->sum('carga_horaria_prevista') < $d->carga_horaria) || $linhas->contains(fn($d)=>!isset($mapa[$d->identificador]) || !$d->docente_id || $d->carga_horaria_prevista <= 0)) throw new \RuntimeException('A matriz de demonstração foi alterada; nenhuma alteração realizada.');
                $insert = fn($t,$v)=>DB::table($t)->insertGetId($v+['created_at'=>now(),'updated_at'=>now()]);
                $periodos=[];
                foreach ($mapa as $p) {
                    $periodos[$p]=DB::table('semestres')->where('identificador',$p)->value('id') ?? $insert('semestres',['identificador'=>$p]);
                }
                if (DB::table('oferta_cursos')->where('curso_id',$curso->id)->where('semestre_id',$periodos[$destinos[0]])->exists()) { $resultados[] = "$nome: oferta já existente, preservada."; continue; }
                // Criar uma turma histórica sem modificar as ofertas atuais nem a RAP atual.
                $oferta=$insert('oferta_cursos',['curso_id'=>$curso->id,'semestre_id'=>$periodos[$destinos[0]],'semestre_fim_id'=>$periodos[$destinos[3]],'quantidade_turmas'=>1,'quantidade_alunos'=>$alunos,'situacao'=>'Concluída','observacao'=>'Oferta histórica com carga horária integralizada (dados simulados).']);
                $aulas=0;
                foreach ($linhas->groupBy('identificador') as $periodo=>$grupo) {
                    $p=$mapa[$periodo];
                    $base=Carbon::create((int)substr($p,0,4),str_ends_with($p,'.1')?2:8,3)->startOfWeek();
                    foreach ($grupo->values() as $i=>$d) {
                        $ch=(int)$d->carga_horaria_prevista;
                        $id=$insert('oferta_disciplinas',['disciplina_id'=>$d->disciplina_id,'semestre_id'=>$periodos[$p],'docente_id'=>$d->docente_id,'oferta_curso_id'=>$oferta,'carga_horaria_prevista'=>$ch,'carga_horaria_cumprida'=>$ch,'horas_legadas'=>0,'quantidade_alunos'=>$alunos]);
                        // Duas aulas de quatro horas por semana, em dias distintos.
                        for ($h=0,$n=0;$h<$ch;$h+=4,$n++) {
                            $data=$base->copy()->addWeeks(intdiv($n,2))->addDays(($i+$n%2*2)%5);
                            $insert('registros_aulas',['oferta_disciplina_id'=>$id,'data_aula'=>$data->toDateString(),'horas_realizadas'=>min(4,$ch-$h),'tipo_atividade'=>$n%2?'Prática':'Teórica','conteudo_ministrado'=>'Atividades de aprendizagem – unidade '.($n+1)]);
                            $aulas++;
                        }
                    }
                }
                $resultados[] = $nome.': '.$linhas->count().' disciplinas, '.$linhas->sum('carga_horaria_prevista').'h cumpridas, '.$aulas.' aulas.';
                }
                return $resultados;
            });
            foreach ($resultado as $mensagem) $this->info($mensagem);
            return self::SUCCESS;
        } catch (\Throwable $e) {
            $this->error($e->getMessage());
            return self::FAILURE;
        }
    }
}
