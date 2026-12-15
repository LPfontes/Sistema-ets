<?php
namespace App\Console\Commands;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;

class OrganizarMatrizes extends Command
{
    protected $signature = 'ets:organizar-matrizes';
    protected $description = 'Organiza os nomes das disciplinas simuladas sem alterar cargas horárias';
    public function handle(): int
    {
        if (!app()->environment('local') || DB::connection()->getDatabaseName() !== 'sistema_ets_demo') {
            $this->error('Use somente o banco sistema_ets_demo em ambiente local.');
            return self::FAILURE;
        }
        $mapa = json_decode(<<<'JSON'
{
  "TEC-ENF-001": {
    "Fundamentos de Enfermagem – 1": "Fundamentos de Enfermagem",
    "Anatomia e Fisiologia – 1": "Anatomia e Fisiologia I",
    "Biossegurança – 1": "Biossegurança",
    "Ética Profissional – 1": "Ética Profissional",
    "Saúde Coletiva – 1": "Saúde Coletiva",
    "Enfermagem Clínica – 1": "Comunicação Terapêutica",
    "Urgência e Emergência – 1": "Psicologia Aplicada",
    "Estágio Supervisionado – 1": "Primeiros Socorros",
    "Fundamentos de Enfermagem – 2": "Anatomia e Fisiologia II",
    "Anatomia e Fisiologia – 2": "Farmacologia",
    "Biossegurança – 2": "Microbiologia",
    "Ética Profissional – 2": "Semiologia",
    "Saúde Coletiva – 2": "Enfermagem Clínica I",
    "Enfermagem Clínica – 2": "Nutrição Aplicada",
    "Urgência e Emergência – 2": "Processos de Esterilização",
    "Estágio Supervisionado – 2": "Práticas de Enfermagem I",
    "Fundamentos de Enfermagem – 3": "Enfermagem Clínica II",
    "Anatomia e Fisiologia – 3": "Enfermagem Cirúrgica",
    "Biossegurança – 3": "Saúde da Mulher",
    "Ética Profissional – 3": "Saúde da Criança",
    "Saúde Coletiva – 3": "Saúde Mental",
    "Enfermagem Clínica – 3": "Saúde do Idoso",
    "Urgência e Emergência – 3": "Vigilância Epidemiológica",
    "Estágio Supervisionado – 3": "Práticas de Enfermagem II",
    "Fundamentos de Enfermagem – 4": "Urgência e Emergência",
    "Anatomia e Fisiologia – 4": "Cuidados Intensivos",
    "Biossegurança – 4": "Saúde do Trabalhador",
    "Ética Profissional – 4": "Gestão em Enfermagem",
    "Saúde Coletiva – 4": "Atenção Domiciliar",
    "Enfermagem Clínica – 4": "Estágio em Clínica Médica",
    "Urgência e Emergência – 4": "Estágio em Saúde Coletiva",
    "Estágio Supervisionado – 4": "Estágio em Clínica Cirúrgica"
  },
  "TEC-SBU-002": {
    "Anatomia Dental – 1": "Anatomia Dental I",
    "Biossegurança Odontológica – 1": "Biossegurança Odontológica",
    "Saúde Bucal Coletiva – 1": "Introdução à Saúde Bucal",
    "Materiais Dentários – 1": "Ética Odontológica",
    "Prática Odontológica – 1": "Informática Aplicada",
    "Anatomia Dental – 2": "Anatomia Dental II",
    "Biossegurança Odontológica – 2": "Microbiologia Oral",
    "Saúde Bucal Coletiva – 2": "Materiais Dentários",
    "Materiais Dentários – 2": "Radiologia Odontológica",
    "Prática Odontológica – 2": "Ergonomia Odontológica",
    "Anatomia Dental – 3": "Dentística",
    "Biossegurança Odontológica – 3": "Periodontia",
    "Saúde Bucal Coletiva – 3": "Odontologia Preventiva",
    "Materiais Dentários – 3": "Instrumentação Odontológica",
    "Prática Odontológica – 3": "Educação em Saúde Bucal",
    "Anatomia Dental – 4": "Urgências Odontológicas",
    "Biossegurança Odontológica – 4": "Gestão de Serviços Odontológicos",
    "Saúde Bucal Coletiva – 4": "Práticas Clínicas",
    "Materiais Dentários – 4": "Estágio Supervisionado",
    "Prática Odontológica – 4": "Projeto Integrador"
  },
  "TEC-CID-003": {
    "Gerontologia – 1": "Gerontologia",
    "Cuidados Básicos – 1": "Cuidados Básicos",
    "Nutrição do Idoso – 1": "Anatomia Humana",
    "Ética e Cidadania – 1": "Ética e Cidadania",
    "Primeiros Socorros – 1": "Comunicação com o Idoso",
    "Práticas de Cuidado – 1": "Promoção da Saúde",
    "Gerontologia – 2": "Nutrição do Idoso",
    "Cuidados Básicos – 2": "Higiene e Conforto",
    "Nutrição do Idoso – 2": "Mobilidade e Acessibilidade",
    "Ética e Cidadania – 2": "Farmacologia Básica",
    "Primeiros Socorros – 2": "Primeiros Socorros",
    "Práticas de Cuidado – 2": "Prevenção de Quedas",
    "Gerontologia – 3": "Doenças Crônicas",
    "Cuidados Básicos – 3": "Saúde Mental do Idoso",
    "Nutrição do Idoso – 3": "Cuidados Domiciliares",
    "Ética e Cidadania – 3": "Atividades de Convivência",
    "Primeiros Socorros – 3": "Cuidados Paliativos",
    "Práticas de Cuidado – 3": "Práticas de Cuidado I",
    "Gerontologia – 4": "Gestão do Cuidado",
    "Cuidados Básicos – 4": "Direitos da Pessoa Idosa",
    "Nutrição do Idoso – 4": "Apoio à Família",
    "Ética e Cidadania – 4": "Práticas de Cuidado II",
    "Primeiros Socorros – 4": "Estágio Supervisionado",
    "Práticas de Cuidado – 4": "Projeto Integrador"
  },
  "TEC-ACL-004": {
    "Biossegurança Laboratorial – 1": "Biossegurança Laboratorial",
    "Hematologia – 1": "Anatomia e Fisiologia",
    "Microbiologia – 1": "Química Aplicada",
    "Bioquímica Clínica – 1": "Ética Profissional",
    "Práticas Laboratoriais – 1": "Introdução ao Laboratório",
    "Biossegurança Laboratorial – 2": "Hematologia I",
    "Hematologia – 2": "Microbiologia I",
    "Microbiologia – 2": "Bioquímica Clínica I",
    "Bioquímica Clínica – 2": "Parasitologia",
    "Práticas Laboratoriais – 2": "Coleta de Amostras",
    "Biossegurança Laboratorial – 3": "Hematologia II",
    "Hematologia – 3": "Microbiologia II",
    "Microbiologia – 3": "Bioquímica Clínica II",
    "Bioquímica Clínica – 3": "Imunologia",
    "Práticas Laboratoriais – 3": "Urinálise",
    "Biossegurança Laboratorial – 4": "Controle de Qualidade",
    "Hematologia – 4": "Gestão Laboratorial",
    "Microbiologia – 4": "Biologia Molecular",
    "Bioquímica Clínica – 4": "Práticas Laboratoriais",
    "Práticas Laboratoriais – 4": "Estágio Supervisionado"
  }
}
JSON, true, 512, JSON_THROW_ON_ERROR);
        try {
            $total = DB::transaction(function () use ($mapa) {
                $total = 0;
                foreach ($mapa as $codigo => $nomes) {
                    $curso = DB::table('cursos')->where('codigo_estrutura', $codigo)->first();
                    if (!$curso) throw new \RuntimeException('Curso não encontrado: '.$codigo);
                    foreach ($nomes as $antigo => $novo) {
                        $modulo = (int) substr($antigo, -1);
                        $base = DB::table('disciplinas as d')->join('modulos as m','m.id','=','d.modulo_id')->where('d.curso_id',$curso->id)->where('m.curso_id',$curso->id)->where('m.periodo_oferta',$modulo)->where('d.categoria','Regular');
                        $linhas = (clone $base)->where('d.nome',$antigo)->select('d.id')->get();
                        if ($linhas->isEmpty() && (clone $base)->where('d.nome',$novo)->exists()) continue;
                        if ($linhas->count() !== 1 || (clone $base)->where('d.nome',$novo)->exists()) throw new \RuntimeException('Matriz inesperada: '.$antigo);
                        $id = $linhas->first()->id;
                        DB::table('disciplinas')->where('id',$id)->update(['nome'=>$novo,'updated_at'=>now()]);
                        // Atualizar somente textos automáticos gerados anteriormente.
                        $ofertas = DB::table('oferta_disciplinas')->where('disciplina_id',$id)->pluck('id');
                        DB::table('registros_aulas')->whereIn('oferta_disciplina_id',$ofertas)->where('conteudo_ministrado','Estudo orientado e atividades de aprendizagem: '.$antigo)->update(['conteudo_ministrado'=>'Estudo orientado e atividades de aprendizagem: '.$novo,'updated_at'=>now()]);
                        $total++;
                    }
                }
                return $total;
            });
            $this->info('Matrizes organizadas: '.$total.' disciplinas atualizadas. Cargas horárias e vínculos preservados.');
            return self::SUCCESS;
        } catch (\Throwable $e) {
            $this->error($e->getMessage());
            return self::FAILURE;
        }
    }
}
