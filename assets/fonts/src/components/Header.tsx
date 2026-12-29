type HeaderProps = {
  dark: boolean
  onThemeChange: (dark: boolean) => void
  onMenuClick: () => void
}

function Header({ dark, onThemeChange, onMenuClick }: HeaderProps) {
  return (
    <header className="flex h-16 shrink-0 items-center justify-between gap-3 border-b border-line bg-surface px-4 sm:px-6 lg:px-8">
      <div className="flex min-w-0 items-center gap-3">
        <button
          type="button"
          onClick={onMenuClick}
          aria-label="Open menu"
          className="rounded-lg border border-line px-3 py-1.5 lg:hidden"
        >
          ☰
        </button>
        <p className="truncate text-xs text-muted sm:text-sm">
          <span className="hidden sm:inline">Lonyamship · </span>Member information
        </p>
      </div>

      <div className="flex shrink-0 items-center gap-3">
        <button
          type="button"
          onClick={() => onThemeChange(!dark)}
          aria-label={dark ? 'Switch to light theme' : 'Switch to dark theme'}
          className="flex h-9 w-9 items-center justify-center rounded-full border border-line hover:bg-soft"
        >
          {dark ? '☀' : '☾'}
        </button>

        <span className="hidden text-sm font-medium md:block">Tsering Wangmo Gurung</span>
        <div className="flex h-9 w-9 items-center justify-center rounded-full bg-soft text-sm font-semibold text-primary">
          TG
        </div>
      </div>
    </header>
  )
}

export default Header
