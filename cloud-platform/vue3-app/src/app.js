const { createApp, ref, onMounted } = Vue

createApp({
  setup() {
    const products = ref([])
    const ranking = ref([])
    const cacheSource = ref('等待请求')
    const feignStatus = ref('等待请求')
    const loading = ref(false)
    const message = ref('')
    const stack = ['Spring Boot', 'Spring', 'Spring MVC', 'MyBatis Plus', 'Redis', 'RabbitMQ', 'Vue 3', 'Nacos', 'Gateway', 'OpenFeign', 'Node.js']

    const imageUrl = path => !path ? '' : (/^https?:/.test(path) ? path : `/legacy${path.startsWith('/') ? '' : '/'}${path}`)
    const json = async (url, options) => {
      const response = await fetch(url, options)
      if (!response.ok) throw new Error(`HTTP ${response.status}`)
      return response.json()
    }
    async function loadProducts() {
      loading.value = true
      try {
        const data = await json('/api/products')
        products.value = data.items
        cacheSource.value = data.cacheSource
      } catch (error) { message.value = `商品服务请求失败：${error.message}` }
      finally { loading.value = false }
    }
    async function loadRanking() {
      try {
        const data = await json('/api/recommendations/top')
        ranking.value = data.ranking
        feignStatus.value = `${data.serviceCall}，读取 ${data.catalogSizeFromFeign} 件商品`
      } catch (error) { message.value = `推荐服务请求失败：${error.message}` }
    }
    async function visit(product) {
      message.value = '正在发送访问事件…'
      try {
        await json(`/api/products/${product.id}/visit`, { method: 'POST' })
        message.value = `“${product.name}”访问事件已进入 RabbitMQ，消费者正在更新 Redis 排行榜`
        setTimeout(loadRanking, 600)
      } catch (error) {
        message.value = `RabbitMQ 尚未启动，访问事件发送失败（${error.message}）`
      }
    }
    onMounted(async () => { await loadProducts(); await loadRanking() })
    return { products, ranking, cacheSource, feignStatus, loading, message, stack, imageUrl, loadProducts, loadRanking, visit }
  },
  template: `
    <main>
      <header class="hero">
        <div><p class="eyebrow">SUMMER PROJECT · DEFENSE DEMO</p><h1>网上电商平台</h1><p class="subtitle">一条可观察、可讲解的课程技术路线</p></div>
        <a class="legacy-link" href="/legacy/springboot707pd/front/index.html" target="_blank">进入原业务系统 →</a>
      </header>
      <section class="stack-panel"><span v-for="item in stack" :key="item" class="badge">{{ item }}</span></section>
      <section class="status-grid">
        <article><small>请求入口</small><strong>Spring Cloud Gateway :9000</strong></article>
        <article><small>商品数据来源</small><strong>{{ cacheSource }}</strong></article>
        <article><small>服务间调用</small><strong>{{ feignStatus }}</strong></article>
        <article><small>异步数据链路</small><strong>RabbitMQ → Redis ZSet</strong></article>
      </section>
      <p v-if="message" class="message">{{ message }}</p>
      <section class="content-grid">
        <div>
          <div class="section-title"><div><p>PRODUCT CATALOG</p><h2>商品目录</h2></div><button @click="loadProducts">再次查询缓存</button></div>
          <div class="products">
            <article v-for="product in products" :key="product.id" class="product-card">
              <img :src="imageUrl(product.picture)" :alt="product.name"><div><span>{{ product.type }}</span><h3>{{ product.name }}</h3><p>¥ {{ product.price }}</p></div>
              <button @click="visit(product)">模拟访问</button>
            </article>
            <p v-if="loading">正在经由 Gateway 加载…</p>
          </div>
        </div>
        <aside>
          <div class="section-title"><div><p>ASYNC RANKING</p><h2>实时热度</h2></div><button @click="loadRanking">刷新</button></div>
          <ol v-if="ranking.length" class="ranking"><li v-for="(item,index) in ranking" :key="item.productId"><span>{{ String(index+1).padStart(2,'0') }}</span><strong>{{ item.productName }}</strong><em>{{ item.visits }} 次</em></li></ol>
          <div v-else class="empty">点击任意商品的“模拟访问”，演示 RabbitMQ 异步消息与 Redis 排行榜。</div>
          <p class="flow">Vue 3 / Node.js<br>↓<br>Gateway + Nacos<br>↓<br>Spring MVC + MyBatis Plus<br>↓<br>RabbitMQ + Redis<br>↓<br>OpenFeign 服务调用</p>
        </aside>
      </section>
    </main>`
}).mount('#app')
