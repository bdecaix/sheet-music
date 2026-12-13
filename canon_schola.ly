

\version "2.26.0"

\language italiano

\header {
  title = "Canon"
  composer = "Schola Vaucresson"
  %poet = ""
  tagline = ##f
}


melodie =   \relative do' {

  \cadenzaOn

  do8[ do16 do8 do] re[ re16 re8( sol)] sol2~ sol4. \bar "|"  
  
  sol8[ sol16 sol8 sol] fa[ fa16 fa8 fa] mi[ mi16 mi8 mi] re[ re16 re8 re] \bar "|"
  
  do[ do16 do8 do8] re[ re16 do8( si8)] do2~ do4. \bar "|"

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
  \omit Staff.TimeSignature
  \melodie
  \melodie
  \melodie
}

deuxiemeVoix = {
  \voiceTwo
  \omit Staff.TimeSignature
  s16*28
  \melodie
  \melodie
  \melodie
}

troisiemeVoix = {
  \voiceThree
  \omit Staff.TimeSignature
  s16*28 s16*28
  \melodie
  \melodie
  \melodie
}


\score {
\new ChoirStaff <<
    \new Staff <<
      \new Voice = "voix1" <<
        \premiereVoix
        \addlyrics { \paroles \paroles \paroles}
      >>
    >>
   \new Staff <<
      \new Voice = "voix2" <<
        \deuxiemeVoix
        \addlyrics { \paroles \paroles \paroles}
      >>
    >>
    \new Staff <<
      \new Voice = "voix3" <<
        \troisiemeVoix
        \addlyrics { \paroles \paroles \paroles}
      >>
    >>
  >>

  \layout {}
  \midi {}
}
