import type { ComponentProps } from 'react'

type ButtonProps = Pick<ComponentProps<'button'>, 'children' | 'disabled' | 'onClick'>

export function Button({ children, disabled, onClick }: ButtonProps) {
  return (
    <button
      type="button"
      disabled={disabled}
      onClick={onClick}
      className="rounded-lg border border-teal-800 px-3 py-2 text-sm font-semibold text-teal-900 enabled:hover:bg-teal-50 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-teal-800 disabled:cursor-not-allowed disabled:border-slate-300 disabled:text-slate-500 sm:px-4"
    >
      {children}
    </button>
  )
}
