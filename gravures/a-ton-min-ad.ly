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
      <ais cis' eis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <bis dis' fis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <cis' eis' gisis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <dis' fis' ais'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <eis' gisis' bis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <fis' ais' cis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <gisis' bis' dis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } \bar "|" <eis' gisis' bis' dis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 2 \finger 1 } <gisis' bis' dis'' fis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 2 \finger 1 }
      \bar "|."
    }
    \addlyrics { \markup "I" \markup "II" \markup "III" \markup "IV" \markup "V" \markup "VI" \markup "VII" \markup \concat { "V" \hspace #0.15 \raise #1.15 \fontsize #-3.5 \override #'(baseline-skip . 1.3) \column { "7" } } \markup \concat { "VII" \hspace #0.15 \raise #1.15 \fontsize #-3.5 \override #'(baseline-skip . 1.3) \column { "7" } } }
    \addlyrics { "m" "dim." "aug." "m" "M" "M" "dim." \markup \concat { "7" \super "e" " dom." } \markup \concat { "7" \super "e" " dim." } }
    \addlyrics { \markup \concat { "A" \raise #0.7 \fontsize #-5 \sharp "m" } \markup \concat { "B" \raise #0.7 \fontsize #-5 \sharp "°" } \markup \concat { "C" \raise #0.7 \fontsize #-5 \sharp "+" } \markup \concat { "D" \raise #0.7 \fontsize #-5 \sharp "m" } \markup \concat { "E" \raise #0.7 \fontsize #-5 \sharp } \markup \concat { "F" \raise #0.7 \fontsize #-5 \sharp } \markup \concat { "G" \raise #0.35 \fontsize #-4 \doublesharp "°" } \markup \concat { "E" \raise #0.7 \fontsize #-5 \sharp "7" } \markup \concat { "G" \raise #0.35 \fontsize #-4 \doublesharp "°7" } }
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
