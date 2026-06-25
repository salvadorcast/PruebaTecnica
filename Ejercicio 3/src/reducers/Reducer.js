export const initialState = {
    transacciones: [],
    page: 1,
    pages: 1,
    filtro: 'todas',
    loading: false,
    error: null
};

export function transaccionesReducer(state, action) {
    switch (action.type) {
        case 'SET_LOADING':
            return {  ...state, loading: true, error: null};

        case 'SET_DATA':
            return { ...state, loading: false, transacciones: action.payload.data, pages: action.payload.pages };

        case 'SET_ERROR':
            return { ...state, loading: false, error: action.payload };

        case 'SET_PAGE':
            return { ...state, page: action.payload };

        case 'SET_FILTER':
            return { ...state, filtro: action.payload, page: 1 };

        default:
            return state;
    }
}