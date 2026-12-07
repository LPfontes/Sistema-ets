<?php
namespace App\Http\Controllers;

use App\Support\RelatorioDownload;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

/** US7: histórico de login e logout dos visitantes, visível apenas ao ADM. */
class RelatorioAcessoController extends Controller
{
    public function index(Request $request)
    {
        $filtro = $request->validate(['email' => 'nullable|string|max:255', 'evento' => 'nullable|in:login,logout']);
        $consulta = DB::table('acessos_usuarios')->where('perfil', 'visitante');
        if (! empty($filtro['email'])) $consulta->where('email_usuario', 'like', '%'.$filtro['email'].'%');
        if (! empty($filtro['evento'])) $consulta->where('evento', $filtro['evento']);
        // US13: o arquivo traz todos os registros do filtro, não só a página atual.
        if ($formato = RelatorioDownload::formato($request)) {
            $acessos = (clone $consulta)->orderByDesc('created_at')->get();
            return RelatorioDownload::responder([
                'titulo' => 'Relatório de acesso dos visitantes',
                'info' => array_values(array_filter([
                    ! empty($filtro['email']) ? 'E-mail contém: ' . $filtro['email'] : null,
                    'Evento: ' . (empty($filtro['evento']) ? 'todos' : ucfirst($filtro['evento'])),
                ])),
                'resumo' => [['Registros', (string) $acessos->count()], ['Logins', (string) $acessos->where('evento', 'login')->count()],
                    ['Logouts', (string) $acessos->where('evento', 'logout')->count()], ['Visitantes', (string) $acessos->pluck('email_usuario')->unique()->count()]],
                'secoes' => [[
                    'colunas' => [['titulo' => 'Visitante', 'peso' => 2], ['titulo' => 'E-mail', 'peso' => 2.2], ['titulo' => 'Data e hora', 'peso' => 1.4],
                        ['titulo' => 'Evento', 'peso' => 0.8], ['titulo' => 'IP', 'peso' => 1.1]],
                    'linhas' => $acessos->map(fn ($acesso) => [$acesso->nome_usuario, $acesso->email_usuario,
                        \Carbon\Carbon::parse($acesso->created_at)->format('d/m/Y H:i:s'), ucfirst($acesso->evento), $acesso->ip ?? '-'])->all(),
                    'vazio' => 'Nenhum acesso registrado.',
                ]],
            ], $formato, 'acessos-visitantes');
        }
        return view('relatorios.acessos', ['acessos' => $consulta->orderByDesc('created_at')->paginate(20)->withQueryString()]);
    }
}
