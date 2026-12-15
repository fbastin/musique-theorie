\version "2.24.3"
%% Fichier produit par outils/generer_accords.py — ne pas modifier à la main.
\paper {
  indent = 0
  ragged-right = ##t
  top-margin = 1\mm
  bottom-margin = 1\mm
  left-margin = 1\mm
  right-margin = 1\mm
  oddHeaderMarkup = ##f
  evenHeaderMarkup = ##f
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  bookTitleMarkup = ##f
  scoreTitleMarkup = ##f
}
\score {
  <<
    \new Staff {
      \accidentalStyle forget
      \clef treble \key c \major \omit Staff.TimeSignature \cadenzaOn
      <ces' ees' ges'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <des' fes' aes'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <ees' ges' bes'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <fes' aes' ces''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <ges' bes' des''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <aes' ces'' ees''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <bes' des'' fes''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } \bar "|" <ges' bes' des'' fes''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 2 \finger 1 } <bes' des'' fes'' aes''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 2 \finger 1 }
      \bar "|."
    }
    \addlyrics { \markup "I" \markup "II" \markup "III" \markup "IV" \markup "V" \markup "VI" \markup "VII" \markup \concat { "V" \hspace #0.15 \raise #1.15 \fontsize #-3.5 \override #'(baseline-skip . 1.3) \column { "7" } } \markup \concat { "VII" \hspace #0.15 \raise #1.15 \fontsize #-3.5 \override #'(baseline-skip . 1.3) \column { "7" } } }
    \addlyrics { "M" "m" "m" "M" "M" "m" "dim." \markup \concat { "7" \super "e" " dom." } \markup \concat { "7" \super "e" " sens." } }
    \addlyrics { \markup \concat { "C" \raise #0.25 \fontsize #-5 \flat } \markup \concat { "D" \raise #0.25 \fontsize #-5 \flat "m" } \markup \concat { "E" \raise #0.25 \fontsize #-5 \flat "m" } \markup \concat { "F" \raise #0.25 \fontsize #-5 \flat } \markup \concat { "G" \raise #0.25 \fontsize #-5 \flat } \markup \concat { "A" \raise #0.25 \fontsize #-5 \flat "m" } \markup \concat { "B" \raise #0.25 \fontsize #-5 \flat "°" } \markup \concat { "G" \raise #0.25 \fontsize #-5 \flat "7" } \markup \concat { "B" \raise #0.25 \fontsize #-5 \flat "m7" \raise #0.25 \fontsize #-5 \flat "5" } }
  >>
  \layout {
    \context {
      \Score
      \override SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/2)
      \override SpacingSpanner.spacing-increment = #2.2
    }
    \context { \Lyrics \override LyricText.font-size = #-1.5
               \override LyricSpace.minimum-distance = #2 }
  }
}
