

\version "2.26.0"

\language italiano

\header {
  title = "Canon"
  composer = "Schola Vaucresson"
  %poet = ""
  tagline = ##f
}

global = {

}

melodie =   \relative do' {
  \cadenzaOn
  do8 do16 do8 do re re16 re8 (sol) sol2~ sol4. \bar "|"  
  
  sol8 sol16 sol8 sol fa fa16 fa8 fa mi mi16 mi8 mi re re16 re8 re \bar "|"
  
  do do16 do8 do8 re re16 do8 (si8) do2~ do4. \bar "|"

  \cadenzaOff
  }

paroles = \lyricmode {
  % Mesures 1 & 2 (9 syllabes : 2x Alléluia + 1 long "ia" ou "Alléluia")
  Al -- lé -- lu -- ia,
  Al -- lé -- lu -- ia, __
  
  % Mesures 3, 4, 5 & 6 (6 fois Alléluia + note finale)
  Al -- lé -- lu -- ia,
  Al -- lé -- lu -- ia,
  Al -- lé -- lu -- ia,
  Al -- lé -- lu -- ia,
  Al -- lé -- lu -- ia,
  Al -- lé -- lu -- ia,

}


premiereVoix = {
  \voiceOne
  \melodie
  \melodie
  \melodie
}

deuxiemeVoix = {
  \voiceTwo
  r1 r2 r8 r8 % Décalage d'une mesure (changez en R1*2 pour 2 mesures)
  \melodie
  \melodie
  \melodie
}

troisiemeVoix = {
  \voiceThree
  r1 r2 r8 r8 r1 r2 r8 r8 % Décalage d'une mesure (changez en R1*2 pour 2 mesures)
  \melodie
  \melodie
  \melodie
}


\score {
\new ChoirStaff <<
    \new Staff <<
      \new Voice = "voix1" <<
        \global
        \premiereVoix
        \addlyrics { \paroles \paroles \paroles}
      >>
    >>
   \new Staff <<
      \new Voice = "voix2" <<
        \global
        \deuxiemeVoix
        \addlyrics { \paroles \paroles \paroles}
      >>
    >>
    \new Staff <<
      \new Voice = "voix3" <<
        \global
        \troisiemeVoix
        \addlyrics { \paroles \paroles \paroles}
      >>
    >>
  >>

  \layout {}
  \midi {}
}
