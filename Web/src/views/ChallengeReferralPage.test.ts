import { flushPromises, mount } from '@vue/test-utils'
import { createMemoryHistory, createRouter } from 'vue-router'
import { afterEach, describe, expect, it, vi } from 'vitest'
import ChallengeReferralPage from './ChallengeReferralPage.vue'

async function open(id: string) {
  const router = createRouter({ history: createMemoryHistory(), routes: [{ path: '/reto/:id', component: ChallengeReferralPage }, { path: '/', component: { template: '<div />' } }] })
  await router.push(`/reto/${id}`)
  await router.isReady()
  const wrapper = mount(ChallengeReferralPage, { global: { plugins: [router] } })
  await flushPromises()
  return wrapper
}

afterEach(() => { vi.unstubAllGlobals(); vi.useRealTimers() })
describe('challenge invitations', () => {
  it('keeps the shared date when opened the following day, with a manual installation fallback', async () => {
    vi.setSystemTime(new Date('2026-12-12T12:00:00Z'))
    vi.stubGlobal('fetch', vi.fn(async () => ({ ok: true, json: async () => ({ entries: [
      { puzzle: { id: 'daily-2026-12-11', title: 'Secret answer' } },
      { puzzle: { id: 'daily-2026-12-12' } },
    ] }) })))
    const wrapper = await open('daily-2026-12-11')
    expect(wrapper.text()).toContain('11/12/2026')
    expect(wrapper.find('strong').text()).toBe('daily-2026-12-11')
    expect(wrapper.find('a').attributes('href')).toContain('/reto/daily-2026-12-11#Intent;')
    expect(wrapper.text()).not.toContain('Secret answer')
    expect(wrapper.text()).not.toContain('12/12/2026')
  })

  it('supports numbered challenges beyond the original thirty', async () => {
    vi.stubGlobal('fetch', vi.fn(async () => ({ ok: true, json: async () => [{ id: 'puzzle-31' }] })))
    const wrapper = await open('puzzle-31')
    expect(wrapper.text()).toContain('Te retaron a resolver el reto 31')
    expect(wrapper.find('strong').text()).toBe('31')
  })

  it.each(['daily-2026-02-29', 'daily-2026-13-01', 'unknown'])('rejects malformed code %s', async id => {
    const fetch = vi.fn()
    vi.stubGlobal('fetch', fetch)
    const wrapper = await open(id)
    expect(wrapper.text()).toContain('Reto no disponible')
    expect(fetch).not.toHaveBeenCalled()
  })

  it('does not substitute another date for an unavailable daily', async () => {
    vi.stubGlobal('fetch', vi.fn(async () => ({ ok: true, json: async () => ({ entries: [] }) })))
    const wrapper = await open('daily-2026-12-11')
    expect(wrapper.text()).toContain('Reto no disponible')
    expect(wrapper.find('strong').exists()).toBe(false)
  })

  it('handles a failed content request', async () => {
    vi.stubGlobal('fetch', vi.fn(async () => { throw new Error('Offline') }))
    expect((await open('daily-2026-12-11')).text()).toContain('vuelve a intentarlo')
  })
})
