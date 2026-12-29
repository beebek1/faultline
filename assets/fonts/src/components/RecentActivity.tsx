import Card from './Card'

const activities = [
  { id: 1, initial: 'S', name: 'Sonam registered a new member', description: 'New member registration · 14 Apr 26, 10:28', time: '5 minutes ago' },
  { id: 2, initial: 'W', name: 'Wangdi recorded a payment', description: 'Annual membership payment · 14 Apr 26, 10:12', time: '3 hours ago' },
  { id: 3, initial: 'T', name: 'Tsering updated a member’s address', description: 'Member address updated · 14 Apr 26, 09:30', time: '2 days ago' },
  { id: 4, initial: 'P', name: 'Pema updated member details', description: 'Member details updated · 14 Apr 26, 08:30', time: 'a week ago' },
]

function RecentActivity() {
  return (
    <Card
      title="Recent Activity"
      subtitle="14 Apr 26, 10:33 snapshot"
      action={
        <button type="button" className="whitespace-nowrap text-sm font-semibold text-primary hover:underline">
          View Logs →
        </button>
      }
    >
      <ul className="divide-y divide-line">
        {activities.map((a) => (
          <li key={a.id} className="flex items-start gap-3 py-3">
            <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-soft text-sm font-semibold text-primary">
              {a.initial}
            </div>
            <div className="min-w-0 flex-1 sm:flex sm:items-center sm:justify-between sm:gap-4">
              <div>
                <p className="text-sm font-semibold">{a.name}</p>
                <p className="mt-0.5 text-xs text-muted">{a.description}</p>
              </div>
              <span className="mt-1 block shrink-0 text-xs text-muted sm:mt-0">{a.time}</span>
            </div>
          </li>
        ))}
      </ul>
    </Card>
  )
}

export default RecentActivity
