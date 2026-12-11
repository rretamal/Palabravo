<script setup lang="ts">
import { computed, ref, watch } from 'vue'
import { useRoute } from 'vue-router'

const route = useRoute()
const code = computed(() => String(route.params.id).trim().toLowerCase())
const dailyDate = computed(() => {
  const value = code.value.slice(6)
  return /^daily-\d{4}-\d{2}-\d{2}$/.test(code.value)
    && !Number.isNaN(Date.parse(`${value}T00:00:00Z`))
    && new Date(`${value}T00:00:00Z`).toISOString().slice(0, 10) === value ? value : null
})
const valid = ref(false)
const loading = ref(true)
const displayCode = computed(() => dailyDate.value ? code.value : code.value.replace(/^puzzle-/, ''))
const heading = computed(() => dailyDate.value
  ? `Te retaron a resolver el reto diario del ${dailyDate.value.split('-').reverse().join('/')}`
  : `Te retaron a resolver el reto ${displayCode.value}`)
const openUrl = computed(() => `intent://palabravo.app/reto/${code.value}#Intent;scheme=https;package=com.palabravo.app;S.browser_fallback_url=${encodeURIComponent('https://play.google.com/store/apps/details?id=com.palabravo.app')};end`)

watch(code, async (id, _previous, onCleanup) => {
  let stale = false
  onCleanup(() => { stale = true })
  valid.value = false
  loading.value = true
  if (!dailyDate.value && !/^puzzle-(0[1-9]|[1-9][0-9]{1,3})$/.test(id)) {
    loading.value = false
    return
  }
  try {
    const response = await fetch(dailyDate.value ? '/content/daily.json' : '/content/v2/puzzles.json')
    if (!response.ok) throw new Error('Content unavailable')
    const catalog = await response.json()
    const exists = dailyDate.value
      ? catalog.entries.some((entry: { puzzle: { id: string } }) => entry.puzzle.id === id)
      : catalog.some((puzzle: { id: string }) => puzzle.id === id)
    if (!stale) valid.value = exists
  } catch {
    if (!stale) valid.value = false
  } finally {
    if (!stale) loading.value = false
  }
}, { immediate: true })
</script>

<template>
  <main class="section">
    <h1>{{ loading ? 'Preparando la invitación…' : valid ? heading : 'Reto no disponible' }}</h1>
    <template v-if="valid">
      <p>Juega el mismo reto que tu amigo, sin revelar sus respuestas.</p>
      <p v-if="dailyDate">El enlace conserva el reto del {{ dailyDate.split('-').reverse().join('/') }}, aunque lo abras otro día.</p>
      <a :href="openUrl">Abrir en Android</a>
      <p>Después de instalar o actualizar Palabravo, vuelve a abrir el enlace o elige «Tengo un código de reto» e ingresa <strong>{{ displayCode }}</strong>.</p>
      <a href="https://play.google.com/store/apps/details?id=com.palabravo.app">Instalar en Google Play</a>
      <p>La versión para iPhone se anunciará cuando esté disponible en App Store.</p>
    </template>
    <p v-else-if="!loading">Comprueba el enlace o vuelve a intentarlo cuando tengas conexión.</p>
    <RouterLink to="/">Conocer Palabravo</RouterLink>
  </main>
</template>
