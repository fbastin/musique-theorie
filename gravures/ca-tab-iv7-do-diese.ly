\version "2.24.3"
%% Fichier produit par outils/generer_cadences.py — ne pas modifier à la main.
#(set-global-staff-size 13)
\paper {
  indent = 0
  ragged-right = ##f
  paper-width = 168\mm
  line-width = 166\mm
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
  \new PianoStaff <<
    \new Lyrics = "noms"
    \new Lyrics = "positions"
    \new Staff = "haut" { \clef treble \accidentalStyle forget \set Staff.printKeyCancellation = ##f \omit Staff.TimeSignature \cadenzaOn \new Voice = "md" { \key cis \major <eis' gis' cis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } <fis' ais' cis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <fis' gis' bis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 4 \finger 2 \finger 1 } <eis' gis' cis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } \bar "|"  <gis' cis'' eis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <ais' cis'' fis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } <gis' bis' fis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } <gis' cis'' eis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } \bar "|"  <cis' eis' gis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <cis' fis' ais'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <bis fis' gis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 4 \finger 1 } <cis' eis' gis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } \bar "||" \key cis \minor <e' gis' cis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } <fis' a' cis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <fis' gis' bis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 4 \finger 2 \finger 1 } <e' gis' cis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } \bar "|"  <gis' cis'' e''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <a' cis'' fis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } <gis' bis' fis''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 2 \finger 1 } <gis' cis'' e''>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } \bar "|"  <cis' e' gis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <cis' fis' a'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } <bis fis' gis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 4 \finger 1 } <cis' e' gis'>1-\tweak self-alignment-X #CENTER ^\markup \override #'(baseline-skip . 1.45) \center-column { \finger 5 \finger 3 \finger 1 } \bar "|." } }
    \new Staff { \clef bass \accidentalStyle forget \set Staff.printKeyCancellation = ##f \omit Staff.TimeSignature \cadenzaOn \key cis \major cis1_5 fis1_2 gis1_1 cis1_5 \bar "|"  cis1_5 fis1_2 gis1_1 cis1_5 \bar "|"  cis1_5 fis1_2 gis1_1 cis1_5 \bar "||" \key cis \minor cis1_5 fis1_2 gis1_1 cis1_5 \bar "|"  cis1_5 fis1_2 gis1_1 cis1_5 \bar "|"  cis1_5 fis1_2 gis1_1 cis1_5 \bar "|." }
    \context Lyrics = "noms" \lyricsto "md" { \markup \tiny \italic "do dièse majeur" _ _ _ _ _ _ _ _ _ _ _ \markup \tiny \italic "do dièse mineur" _ _ _ _ _ _ _ _ _ _ _ }
    \context Lyrics = "positions" \lyricsto "md" { \markup \tiny \italic "octave" _ _ _ \markup \tiny \italic "tierce" _ _ _ \markup \tiny \italic "quinte" _ _ _ \markup \tiny \italic "octave" _ _ _ \markup \tiny \italic "tierce" _ _ _ \markup \tiny \italic "quinte" _ _ _ }
  >>
  \layout {
    \context {
      \Score
      \override SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/2)
      \override SpacingSpanner.spacing-increment = #1.0
    }
    \context {
      \Lyrics
      \override LyricText.self-alignment-X = #LEFT
      \override LyricText.extra-spacing-width = #'(+inf.0 . -inf.0)
      \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = #0.2
      \override VerticalAxisGroup.nonstaff-nonstaff-spacing.padding = #0.1
    }
  }
}
