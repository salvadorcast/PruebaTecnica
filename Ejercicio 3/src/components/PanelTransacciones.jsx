import { useEffect, useReducer } from 'react';

import {
    initialState,
    transaccionesReducer,
} from '../reducers/Reducer';

import { mockFetch } from '../services/mockFetch';

export default function PanelTransacciones() {
    const [state, dispatch] = useReducer(transaccionesReducer,initialState);

    useEffect(() => {
        const controller = new AbortController();

        async function cargarDatos() {
            dispatch({ type: 'SET_LOADING'});

            try {
                const resultado = await mockFetch( state.page, state.filtro);

                if (!controller.signal.aborted) {
                    dispatch({ type: 'SET_DATA',payload: resultado});
                }
            } catch (error) {
                if (!controller.signal.aborted) {
                    dispatch({ type: 'SET_ERROR', payload: 'Error al obtener transacciones'});
                }
            }
        }

        cargarDatos();

        return () => { controller.abort() };
        
    }, [state.page, state.filtro]);

    const cambiarFiltro = (filtro) => {
        dispatch({type: 'SET_FILTER', payload: filtro});
    };

    const paginaAnterior = () => {
        if (state.page > 1) {
            dispatch({ type: 'SET_PAGE', payload: state.page - 1});
        }
    };

    const paginaSiguiente = () => {
        if (state.page < state.pages) {
            dispatch({ type: 'SET_PAGE', payload: state.page + 1});
        }
    };

    if (state.loading) {
        return (
            <div>
                <h2>Cargando transacciones...</h2>
            </div>
        );
    }

    if (state.error) {
        return (
            <div>
                <h2>{state.error}</h2>
            </div>
        );
    }

    return (
        <div style={{ padding: '20px' }}>
            <h1>Panel de Transacciones</h1> 
            
            <div style={{ marginBottom: '20px', display: 'flex', gap: '10px' }} >
                
                <button onClick={() => cambiarFiltro('todas')}> Todas</button>
                <button onClick={() => cambiarFiltro('pendiente')}> Pendiente</button>
                <button onClick={() => cambiarFiltro('aprobado')}> Aprobado</button> 
                <button onClick={() => cambiarFiltro('rechazado')}> Rechazado</button>

            </div> 

            <table border="1" cellPadding="10" style={{ width: '100%', borderCollapse: 'collapse',}}>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Cliente</th>
                        <th>Monto</th>
                        <th>Estado</th>
                        <th>Fecha</th>
                    </tr>
                </thead>

                <tbody>
                    {state.transacciones.map((t) => (
                        <tr key={t.id}>
                            <td>{t.id}</td>
                            <td>{t.cliente}</td>
                            <td>${t.monto}</td>
                            <td>{t.estado}</td>
                            <td> {new Date(t.fecha).toLocaleDateString('es-MX')}</td>
                        </tr>
                    ))}
                </tbody>
            </table>

         

            <div style={{  marginTop: '20px', display: 'flex', gap: '10px', alignItems: 'center', }} >
                <button onClick={paginaAnterior} disabled={state.page === 1}> Anterior </button> 
                <span> Página {state.page} de {state.pages} </span> 
                <button onClick={paginaSiguiente} disabled={state.page === state.pages}> Siguiente</button>
            </div>
        </div>
    );
}