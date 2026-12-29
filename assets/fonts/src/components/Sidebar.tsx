const links = ['Dashboard', 'Member Directory', 'Payments', 'Events', 'Dhukuti', 'Admin & Reports']

type SidebarProps = {
  open: boolean
  onClose: () => void
}

function Sidebar({ open, onClose }: SidebarProps) {
  return (
    <>
      {/* Dark backdrop on small screens */}
      {open && <div className="fixed inset-0 z-20 bg-black/50 lg:hidden" onClick={onClose} />}

      <aside
        className={`fixed inset-y-0 left-0 z-30 flex w-64 shrink-0 flex-col overflow-y-auto bg-sidebar px-4 py-6 text-white transition-all lg:visible lg:static lg:translate-x-0 ${
          open ? 'visible translate-x-0' : 'invisible -translate-x-full'
        }`}
      >
        <div className="mb-8 flex items-center gap-3 px-1">
          <img
            src="/images/logo.png"
            alt="Lo Nyamship logo"
            className="h-14 w-14 rounded-full bg-white object-contain"
          />
          <div>
            <p className="text-lg font-bold">LMIMS</p>
            <p className="text-xs text-slate-300">Lo Nyamship</p>
          </div>
        </div>

        <nav className="flex-1">
          <ul className="space-y-1">
            {links.map((link) => {
              const active = link === 'Dashboard'
              return (
                <li key={link}>
                  <a
                    href="#"
                    onClick={onClose}
                    aria-current={active ? 'page' : undefined}
                    className={`block rounded-lg border-l-4 px-4 py-3 text-sm font-medium ${
                      active
                        ? 'border-gold bg-sidebar-active text-white'
                        : 'border-transparent text-slate-300 hover:bg-sidebar-active hover:text-white'
                    }`}
                  >
                    {link}
                  </a>
                </li>
              )
            })}
          </ul>
        </nav>

        <div className="border-t border-white/15 px-1 pt-4">
          <p className="text-sm font-semibold">Admin User</p>
          <p className="mt-0.5 text-xs text-slate-300">Administrator</p>
        </div>
      </aside>
    </>
  )
}

export default Sidebar
