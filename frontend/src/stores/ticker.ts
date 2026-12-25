import { create } from 'zustand'
import { persist } from 'zustand/middleware'

export interface TickerItem {
  id: string
  source: string
  headline: string
  ts: number
  href?: string
}

interface TickerStore {
  items: TickerItem[]
  push: (item: TickerItem) => void
  clear: () => void
}

const TICKER_CAP = 50
const WIKI = 'Wikipedia'
const WIKI_CAP = 6

export const useTicker = create<TickerStore>()(
  persist(
    (set) => ({
      items: [],
      push: (item) =>
        set((s) => {
          const seen = s.items.some(
            (i) =>
              i.id === item.id ||
              (item.source === WIKI && i.headline === item.headline)
          )
          if (seen) return s
          const all = [...s.items, item]
          const wiki = all.filter((i) => i.source === WIKI).slice(-WIKI_CAP)
          const rest = all.filter((i) => i.source !== WIKI).slice(-TICKER_CAP)
          return { items: [...wiki, ...rest] }
        }),
      clear: () => set({ items: [] }),
    }),
    {
      name: 'wiki-news',
      partialize: (s) => ({ items: s.items.filter((i) => i.source === WIKI) }),
    }
  )
)