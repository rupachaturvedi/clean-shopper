import './Badge.css';

export type BadgeStatus = 'verified' | 'caution';

interface BadgeProps {
  status: BadgeStatus;
  className?: string;
}

const LABEL: Record<BadgeStatus, string> = {
  verified: 'Verified',
  caution: 'Caution',
};

const ICON: Record<BadgeStatus, string> = {
  verified: '✓',
  caution: '⚠',
};

export default function Badge({ status, className = '' }: BadgeProps) {
  return (
    <span className={`badge badge-${status} ${className}`.trim()}>
      <span aria-hidden="true">{ICON[status]}</span> {LABEL[status]}
    </span>
  );
}
