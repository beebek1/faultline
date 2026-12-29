import { useEffect, useState } from 'react'
import Dashboard from './components/Dashboard'
import Header from './components/Header'
import Sidebar from './components/Sidebar'

function App() {
  const [menuOpen, setMenuOpen] = useState(false)
  const [dark, setDark] = useState(() => localStorage.getItem('theme') === 'dark')

  useEffect(() => {
    document.documentElement.classList.toggle('dark', dark)
    localStorage.setItem('theme', dark ? 'dark' : 'light')
  }, [dark])

  return (
    <div className="flex h-dvh overflow-hidden">
      <Sidebar open={menuOpen} onClose={() => setMenuOpen(false)} />
      <div className="flex min-w-0 flex-1 flex-col">
        <Header dark={dark} onThemeChange={setDark} onMenuClick={() => setMenuOpen(true)} />
        {/* Only this area scrolls; sidebar and top bar stay put */}
        <div className="min-h-0 flex-1 overflow-y-auto">
          <Dashboard />
        </div>
      </div>
    </div>
  )
}

export default App
