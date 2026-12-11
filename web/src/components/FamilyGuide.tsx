import { familyGuide } from '../lib/familyGuide'

export default function FamilyGuide({ className = '' }: { className?: string }) {
  return (
    <section className={`family-guide ${className}`.trim()} aria-label={familyGuide.en.title}>
      {(['so', 'en'] as const).map((lang) => (
        <div className="family-guide-col" key={lang} lang={lang}>
          <h2>{familyGuide[lang].title}</h2>
          <ol>{familyGuide[lang].steps.map((step) => <li key={step}>{step}</li>)}</ol>
          <p className="family-guide-note">{familyGuide[lang].note}</p>
        </div>
      ))}
    </section>
  )
}
