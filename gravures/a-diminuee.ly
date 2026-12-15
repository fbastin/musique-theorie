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
      <gis' b' d'' f''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 2 \finger 1 } <b' d'' f'' aes''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 2 \finger 1 } <d' f' aes' ces''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 2 \finger 1 } <eis' gis' b' d''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 2 \finger 1 }
      \bar "|."
    }
    \addlyrics { "la mineur" "do mineur" "mi bémol mineur" "fa dièse mineur" }
  >>
  \layout {
    \context {
      \Score
      \override SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/2)
      \override SpacingSpanner.spacing-increment = #3.2
    }
    \context { \Lyrics \override LyricText.font-size = #-1.5
               \override LyricSpace.minimum-distance = #2 }
  }
}
