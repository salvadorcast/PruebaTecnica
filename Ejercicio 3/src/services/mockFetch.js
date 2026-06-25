const estados = [ 'Pendiente', 'Aprobado', 'Rechazado'];

const transacciones = Array.from(
    { length: 70 },
    (_, index) => ({
        id: index + 1,
        cliente: `Cliente ${index + 1}`,
        monto: Number((Math.random() * 5000).toFixed(2)),
        estado: estados[  Math.floor(Math.random() * estados.length)], fecha: new Date(Date.now() - Math.random() * 10000000000).toISOString().split('T')[0]
    })
);

export async function mockFetch(page = 1, estado = 'todas' ) {
    await new Promise((resolve) =>
        setTimeout(resolve, 800)
    );

    const pageSize = 10;

    const filtradas = estado === 'todas' ? transacciones : transacciones.filter((t) => t.estado === estado);

    const start = (page - 1) * pageSize;

    return {
        data: filtradas.slice(start, start + pageSize),
        total: filtradas.length,
        pages: Math.ceil(filtradas.length / pageSize),
    };
}