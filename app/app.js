const $ = sel => document.querySelector(sel)
const GET = (url) => axios.get('/odata/v4/fleet' + url)
const POST = (cmd, data) => axios.post('/odata/v4/fleet' + cmd, data)

const spacefarersApp = Vue.createApp({

    data() {
        return {
            list: [],
            spacefarer: undefined,
            user: undefined,
            successMessage: '',
            errorMessage: ''
        }
    },

    methods: {

        search: ({ target: { value: v } }) => {
            let filter = v ? `?$filter=contains(Name,'${v}')` : ''
            spacefarersApp.fetch(filter)
        },

        async fetch(query = '') {
            const { data } = await GET(`/Spacefarers${query}`)
            this.list = data.value
        },

        async inspect(eve) {
            const sf = this.list[eve.currentTarget.rowIndex - 1]
            const { data } = await GET(`/Spacefarers(${sf.ID})?$expand=Department`)
            this.spacefarer = data
            this.successMessage = ''
            this.errorMessage = ''
        },

        async embark() {
            try {
                const { data } = await POST(`/embarkOnAdventure`, { spacefarerId: this.spacefarer.ID })
                this.successMessage = data.value || 'Embarkation successful!'
                this.errorMessage = ''
            } catch (err) {
                this.errorMessage = err.response?.data?.error?.message || 'Embarkation failed!'
                this.successMessage = ''
            }
        },

        async login() {
            try {
                const { data: user } = await axios.post('/user/login', {})
                if (user.id !== 'anonymous') this.user = user
            } catch (err) {
                this.user = { id: 'Login failed' }
            }
        },

        async getUserInfo() {
            try {
                const { data: user } = await axios.get('/user/me')
                if (user.id !== 'anonymous') this.user = user
            } catch (err) {
                this.user = { id: 'Error fetching user info' }
            }
        }
    },

    mounted() {
        this.getUserInfo()
        this.fetch()
    }

}).mount('#app')

axios.interceptors.request.use(csrfToken)
function csrfToken(request) {
    if (request.method === 'head' || request.method === 'get') return request
    if ('csrfToken' in document) {
        request.headers['x-csrf-token'] = document.csrfToken
        return request
    }
    return fetchToken().then(token => {
        document.csrfToken = token
        request.headers['x-csrf-token'] = document.csrfToken
        return request
    }).catch(() => {
        document.csrfToken = null
        return request
    })

    function fetchToken() {
        return axios.get('/', { headers: { 'x-csrf-token': 'fetch' } })
            .then(res => res.headers['x-csrf-token'])
    }
}
