 <?php

// Archivo: ejercicio2/TransaccionController.php

namespace App\Http\Controllers;

use App\Models\Transaccion;
use App\Models\Cliente;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class TransaccionController extends Controller
{
    public function index(Request $request)
    {
        /*
         - Problema 1:
          Se recibe cliente_id sin validar.
          Si llega vacío, con texto o con un valor inválido,
          la consulta puede comportarse de forma inesperada.
         
          Mejora:  Validar que el identificador exista y sea numérico.
         */
        $request->validate([
            'cliente_id' => 'required|integer|exists:clientes,id'
        ]);

        $clienteId = $request->input('cliente_id');

        /*
         - Problema 2:
          La consulta SQL se construía concatenando texto.
          Un usuario malintencionado podría modificar la consulta
          enviando valores manipulados.
         
          Riesgo: Exposición o modificación de información sensible.
         
          Mejora: Utilizar parámetros enlazados para que Laravel gestione los valores de forma segura.
         */
        $rows = DB::select(
            "SELECT * FROM transacciones WHERE cliente_id = ?",
            [$clienteId]
        );

        return response()->json($rows);
    }

    public function store(Request $request)
    {
        /*
         - Problema 3:
          No existía validación de datos de entrada.
          Se podían guardar montos negativos, campos vacíos
          o formatos incorrectos.
         
          Riesgo: Información inconsistente en el sistema financiero.
         
          Mejora: Validar todos los datos antes de guardar.

         */
        $validated = $request->validate([
            'cliente_id' => 'required|integer|exists:clientes,id',
            'monto' => 'required|numeric|min:0.01|max:99999999.99',
            'tipo' => 'required|in:DEPOSITO,RETIRO,TRANSFERENCIA',
            'referencia' => 'nullable|string|max:100'
        ]);

        /*
         - Problema 4:
          Se utilizaba $request->all().
          Esto permite que un usuario envíe campos adicionales
          que no deberían modificarse.
         
          Riesgo: Alteración de información sensible o registros corruptos.
         
          Mejora: Guardar únicamente los campos previamente validados.
         */
        $t = Transaccion::create($validated);

        return response()->json($t, 201);
    }

    public function resumenClientes()
    {
        /*
         - Problema 5:
          Se cargaban las transacciones dentro de un ciclo.
          Cuando existen muchos clientes, se ejecutan consultas
          adicionales innecesarias y el rendimiento cae rápidamente.
         
          Riesgo:  Lentitud del sistema y consumo excesivo de recursos.
         
          Mejora: Cargar la relación de una sola vez mediante eager loading.
         */
        $clientes = Cliente::with('transacciones')->get();

        return response()->json($clientes);
    }
}
