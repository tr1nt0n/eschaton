  %! abjad.LilyPondFile._get_format_pieces()
\version "2.23.81"
  %! abjad.LilyPondFile._get_format_pieces()
\language "english"
  %! abjad.LilyPondFile._get_format_pieces()
\version "2.23.81"
  %! abjad.LilyPondFile._get_format_pieces()
\language "english"
\include "/Users/trintonprater/scores/eschaton/eschaton/build/section-stylesheet.ily"
\include "/Users/trintonprater/abjad/abjad/scm/abjad.ily"
  %! abjad.LilyPondFile._get_format_pieces()
\score
  %! abjad.LilyPondFile._get_format_pieces()
{
    \context Score = "Score"
    <<
        \context TimeSignatureContext = "Global Context"
        {
            \time 4/8
            s1 * 1/2
            \noBreak
            \time 9/16
            s1 * 9/16
            \break
            \once \override Score.TimeSignature.stencil = ##f
            \time 9/16
            s1 * 9/16
            \noBreak
            \time 4/8
            s1 * 1/2
            \break
            \once \override Score.TimeSignature.stencil = ##f
            \time 4/8
            s1 * 1/2
            \noBreak
            \time 5/8
            s1 * 5/8
            \break
            \time 3/8
            s1 * 3/8
            \noBreak
            \once \override Score.TimeSignature.stencil = ##f
            \time 3/8
            s1 * 3/8
            \break
            \noPageBreak
            \once \override Score.TimeSignature.stencil = ##f
              %! +SCORE
            \set Score.proportionalNotationDuration = #(ly:make-moment 1/100)
            \time 3/8
            s1 * 3/8
            \break
            \pageBreak
              %! +SCORE
            \set Score.proportionalNotationDuration = #(ly:make-moment 1/40)
            \once \override Score.TimeSignature.stencil = ##f
            \time 3/8
            s1 * 3/8
            \noBreak
            \time 5/8
            s1 * 5/8
            \break
            \once \override Score.TimeSignature.stencil = ##f
            \time 5/8
            s1 * 5/8
            \noBreak
            \time 4/8
            s1 * 1/2
            \pageBreak
        }
        \tag #'group1
        {
            \context StaffGroup = "Staff Group"
            <<
                \tag #'group2
                {
                    \context GrandStaff = "sub group 1"
                    <<
                        \tag #'voice1
                        {
                            \context Staff = "altoflute staff"
                            {
                                \context Voice = "altoflute voice"
                                {
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Flute }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Fl. }
                                    cs'2
                                    - \tenuto
                                    \p
                                    - \tweak X-extent ##f
                                    - \tweak padding 0
                                    ^ \markup {
                                                \hspace #-0.5
                                                \override #'(font-name . "ekmelos")
                                                \fontsize #7
                                                {
                                                    {
                                                        \char ##xe610
                                                    }
                                                    \hspace #-0.77
                                                    {
                                                        \char ##xe611
                                                    }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                }
                                            }
                                    - \tweak X-extent ##f
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset 0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-largo \hspace #0.5 }
                                    \startTextSpanOne
                                    cs'4.
                                    - \tenuto
                                    - \tweak X-extent ##f
                                    - \tweak padding 0
                                    ^ \markup {
                                                \hspace #-0.5
                                                \override #'(font-name . "ekmelos")
                                                \fontsize #7
                                                {
                                                    {
                                                        \char ##xe610
                                                    }
                                                    \hspace #-0.77
                                                    {
                                                        \char ##xe611
                                                    }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                }
                                            }
                                    \stopTextSpanOne
                                    - \tweak X-extent ##f
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset 0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-moderato \hspace #0.5 }
                                    \startTextSpanOne
                                    ~
                                    cs'8.
                                    cs'4.
                                    - \tenuto
                                    - \tweak X-extent ##f
                                    - \tweak padding 0
                                    ^ \markup {
                                                \hspace #-0.5
                                                \override #'(font-name . "ekmelos")
                                                \fontsize #7
                                                {
                                                    {
                                                        \char ##xe610
                                                    }
                                                    \hspace #-0.77
                                                    {
                                                        \char ##xe611
                                                    }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                }
                                            }
                                    \stopTextSpanOne
                                    - \tweak X-extent ##f
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset 0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-largo \hspace #0.5 }
                                    \startTextSpanOne
                                    ~
                                    cs'8.
                                    cs'2
                                    - \tenuto
                                    - \tweak X-extent ##f
                                    - \tweak padding 0
                                    ^ \markup {
                                                \hspace #-0.5
                                                \override #'(font-name . "ekmelos")
                                                \fontsize #7
                                                {
                                                    {
                                                        \char ##xe610
                                                    }
                                                    \hspace #-0.77
                                                    {
                                                        \char ##xe611
                                                    }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                }
                                            }
                                    \stopTextSpanOne
                                    - \tweak X-extent ##f
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset 0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-stretto \hspace #0.5 }
                                    \startTextSpanOne
                                    cs'2
                                    - \tenuto
                                    - \tweak X-extent ##f
                                    - \tweak padding 0
                                    ^ \markup {
                                                \hspace #-0.5
                                                \override #'(font-name . "ekmelos")
                                                \fontsize #7
                                                {
                                                    {
                                                        \char ##xe610
                                                    }
                                                    \hspace #-0.77
                                                    {
                                                        \char ##xe611
                                                    }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                }
                                            }
                                    \stopTextSpanOne
                                    - \tweak X-extent ##f
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset 0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-moderato \hspace #0.5 }
                                    \startTextSpanOne
                                    cs'4.
                                    - \tenuto
                                    - \tweak X-extent ##f
                                    - \tweak padding 0
                                    ^ \markup {
                                                \hspace #-0.5
                                                \override #'(font-name . "ekmelos")
                                                \fontsize #7
                                                {
                                                    {
                                                        \char ##xe610
                                                    }
                                                    \hspace #-0.77
                                                    {
                                                        \char ##xe611
                                                    }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe610
                                                        }
                                                        \hspace #-0.77
                                                        {
                                                            \char ##xe611
                                                        }
                                                }
                                            }
                                    \stopTextSpanOne
                                    - \tweak X-extent ##f
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset 0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-largo \hspace #0.5 }
                                    \startTextSpanOne
                                    \times 2/3
                                    {
                                        cs'4
                                        - \tenuto
                                        \stopTextSpanOne
                                        - \tweak X-extent ##f
                                        - \tweak Y-extent ##f
                                        - \tweak Y-offset 0.5
                                        - \tweak padding #12.5
                                        - \abjad-solid-line-with-arrow
                                        - \tweak bound-details.left.text \markup \concat { \tremolo-moderato \hspace #0.5 }
                                        - \tweak bound-details.right.text \tremolo-largo
                                        \startTextSpanOne
                                        cs'8
                                        - \tenuto
                                        \stopTextSpanOne
                                    }
                                    r4.
                                    \override TupletNumber.text = \markup \scale #'(0.75 . 0.75) \score
                                        {
                                            \context Score = "Score"
                                            \with
                                            {
                                                \override SpacingSpanner.spacing-increment = 0.5
                                                proportionalNotationDuration = ##f
                                            }
                                            <<
                                                \context RhythmicStaff = "Rhythmic_Staff"
                                                \with
                                                {
                                                    \remove Time_signature_engraver
                                                    \remove Staff_symbol_engraver
                                                    \override Stem.direction = #up
                                                    \override Stem.length = 5
                                                    \override TupletBracket.bracket-visibility = ##t
                                                    \override TupletBracket.direction = #up
                                                    \override TupletBracket.minimum-length = 4
                                                    \override TupletBracket.padding = 1.25
                                                    \override TupletBracket.shorten-pair = #'(-1 . -1.5)
                                                    \override TupletBracket.springs-and-rods = #ly:spanner::set-spacing-rods
                                                    \override TupletNumber.font-size = 0
                                                    \override TupletNumber.text = #tuplet-number::calc-fraction-text
                                                    tupletFullLength = ##t
                                                }
                                                {
                                                    c'2.
                                                }
                                            >>
                                            \layout
                                            {
                                                indent = 0
                                                ragged-right = ##t
                                            }
                                        }
                                    \times 48/73
                                    {
                                        \set fontSize = #-3
                                        \my-hack-slash
                                        \override Staff.Beam.beam-thickness = #0.45
                                        \set stemLeftBeamCount = 0
                                        \set stemRightBeamCount = 1
                                        \override Staff.Stem.stemlet-length = 0.75
                                        a'64
                                        \pp
                                        [
                                        (
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        b''''64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        )
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \pp
                                        (
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        b''''64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        )
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \pp
                                        (
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        b''''64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        )
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \pp
                                        (
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        b''''64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        )
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \pp
                                        (
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a'''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        cs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        e''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        gqs''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        \tweak style #'harmonic
                                        a''''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 0
                                        \revert Staff.Stem.stemlet-length
                                        \tweak style #'harmonic
                                        b''''64
                                        \ff
                                        )
                                        ]
                                        \set fontSize = #-1
                                        \revert Staff.Beam.beam-thickness
                                    }
                                    \revert TupletNumber.text
                                    c'4.
                                    ~
                                    c'4.
                                    c'4
                                    ~
                                    c'4
                                    c'4.
                                    ~
                                    c'2
                                }
                            }
                        }
                        \tag #'voice2
                        {
                            \context Staff = "oboe staff"
                            {
                                \context Voice = "oboe voice"
                                {
                                    \once \override TrillPitchHead.stencil = #ly:text-interface::print
                                    \once \override TrillPitchHead.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \musicglyph "noteheads.s0harmonic"
                                                                \raise #-2 \musicglyph "noteheads.s0harmonic"
                                                            }
                                                        }
                                    \once \override TrillPitchAccidental.stencil = #ly:text-interface::print
                                    \once \override TrillPitchAccidental.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \accidental #1/4
                                                                \raise #-2 \accidental #1/4
                                                            }
                                                        }
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Oboe }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Ob. }
                                    \pitchedTrill
                                    <
                                        \tweak style #'harmonic
                                        f''
                                        \tweak style #'harmonic
                                        cqf'''
                                    >2
                                    - \tenuto
                                    \pp
                                    - \tweak X-extent ##f
                                    - \tweak X-offset -5
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset -0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-largo \hspace #0.5 }
                                    - \tweak bound-details.right.padding 2
                                    \startTextSpanOne
                                    \startTrillSpan bqs''
                                    \once \override TrillPitchHead.stencil = #ly:text-interface::print
                                    \once \override TrillPitchHead.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \musicglyph "noteheads.s0harmonic"
                                                                \raise #-2 \musicglyph "noteheads.s0harmonic"
                                                            }
                                                        }
                                    \once \override TrillPitchAccidental.stencil = #ly:text-interface::print
                                    \once \override TrillPitchAccidental.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \accidental #1/4
                                                                \raise #-2 \accidental #1/4
                                                            }
                                                        }
                                    \pitchedTrill
                                    <
                                        \tweak style #'harmonic-mixed
                                        f''
                                        \tweak style #'harmonic-mixed
                                        cqf'''
                                    >4.
                                    - \tenuto
                                    \stopTextSpanOne
                                    \stopTrillSpan
                                    - \tweak X-extent ##f
                                    - \tweak X-offset -5
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset -0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-moderato \hspace #0.5 }
                                    - \tweak bound-details.right.padding 2
                                    \startTextSpanOne
                                    ~
                                    \startTrillSpan bqs''
                                    <
                                        \tweak style #'harmonic
                                        f''
                                        \tweak style #'harmonic
                                        cqf'''
                                    >8.
                                    \once \override TrillPitchHead.stencil = #ly:text-interface::print
                                    \once \override TrillPitchHead.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \musicglyph "noteheads.s0harmonic"
                                                                \raise #-2 \musicglyph "noteheads.s0harmonic"
                                                            }
                                                        }
                                    \once \override TrillPitchAccidental.stencil = #ly:text-interface::print
                                    \once \override TrillPitchAccidental.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \accidental #1/4
                                                                \raise #-2 \accidental #1/4
                                                            }
                                                        }
                                    \pitchedTrill
                                    <
                                        \tweak style #'harmonic-mixed
                                        f''
                                        \tweak style #'harmonic-mixed
                                        cqf'''
                                    >4.
                                    - \tenuto
                                    \stopTextSpanOne
                                    \stopTrillSpan
                                    - \tweak X-extent ##f
                                    - \tweak X-offset -5
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset -0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-largo \hspace #0.5 }
                                    - \tweak bound-details.right.padding 2
                                    \startTextSpanOne
                                    ~
                                    \startTrillSpan bqs''
                                    <
                                        \tweak style #'harmonic
                                        f''
                                        \tweak style #'harmonic
                                        cqf'''
                                    >8.
                                    \once \override TrillPitchHead.stencil = #ly:text-interface::print
                                    \once \override TrillPitchHead.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \musicglyph "noteheads.s0harmonic"
                                                                \raise #-2 \musicglyph "noteheads.s0harmonic"
                                                            }
                                                        }
                                    \once \override TrillPitchAccidental.stencil = #ly:text-interface::print
                                    \once \override TrillPitchAccidental.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \accidental #1/4
                                                                \raise #-2 \accidental #1/4
                                                            }
                                                        }
                                    \pitchedTrill
                                    <
                                        \tweak style #'harmonic
                                        f''
                                        \tweak style #'harmonic
                                        cqf'''
                                    >2
                                    - \tenuto
                                    \stopTextSpanOne
                                    \stopTrillSpan
                                    - \tweak X-extent ##f
                                    - \tweak X-offset -5
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset -0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-stretto \hspace #0.5 }
                                    - \tweak bound-details.right.padding 2
                                    \startTextSpanOne
                                    \startTrillSpan bqs''
                                    \once \override TrillPitchHead.stencil = #ly:text-interface::print
                                    \once \override TrillPitchHead.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \musicglyph "noteheads.s0harmonic"
                                                                \raise #-2 \musicglyph "noteheads.s0harmonic"
                                                            }
                                                        }
                                    \once \override TrillPitchAccidental.stencil = #ly:text-interface::print
                                    \once \override TrillPitchAccidental.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \accidental #1/4
                                                                \raise #-2 \accidental #1/4
                                                            }
                                                        }
                                    \pitchedTrill
                                    <
                                        \tweak style #'harmonic
                                        f''
                                        \tweak style #'harmonic
                                        cqf'''
                                    >2
                                    - \tenuto
                                    \stopTextSpanOne
                                    \stopTrillSpan
                                    - \tweak X-extent ##f
                                    - \tweak X-offset -5
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset -0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-moderato \hspace #0.5 }
                                    - \tweak bound-details.right.padding 2
                                    \startTextSpanOne
                                    \startTrillSpan bqs''
                                    \once \override TrillPitchHead.stencil = #ly:text-interface::print
                                    \once \override TrillPitchHead.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \musicglyph "noteheads.s0harmonic"
                                                                \raise #-2 \musicglyph "noteheads.s0harmonic"
                                                            }
                                                        }
                                    \once \override TrillPitchAccidental.stencil = #ly:text-interface::print
                                    \once \override TrillPitchAccidental.text = \markup {
                                                            \fontsize #-1.75
                                                            {
                                                                \combine
                                                                \accidental #1/4
                                                                \raise #-2 \accidental #1/4
                                                            }
                                                        }
                                    \pitchedTrill
                                    <
                                        \tweak style #'harmonic-mixed
                                        f''
                                        \tweak style #'harmonic-mixed
                                        cqf'''
                                    >4.
                                    - \tenuto
                                    \stopTextSpanOne
                                    \stopTrillSpan
                                    - \tweak X-extent ##f
                                    - \tweak X-offset -5
                                    - \tweak Y-extent ##f
                                    - \tweak Y-offset -0.5
                                    - \tweak padding #12.5
                                    - \abjad-solid-line-with-arrow
                                    - \tweak bound-details.left.text \markup \concat { \tremolo-largo \hspace #0.5 }
                                    - \tweak bound-details.right.padding 2
                                    \startTextSpanOne
                                    \startTrillSpan bqs''
                                    \times 2/3
                                    {
                                        \once \override TrillPitchHead.stencil = #ly:text-interface::print
                                        \once \override TrillPitchHead.text = \markup {
                                                                \fontsize #-1.75
                                                                {
                                                                    \combine
                                                                    \musicglyph "noteheads.s0harmonic"
                                                                    \raise #-2 \musicglyph "noteheads.s0harmonic"
                                                                }
                                                            }
                                        \once \override TrillPitchAccidental.stencil = #ly:text-interface::print
                                        \once \override TrillPitchAccidental.text = \markup {
                                                                \fontsize #-1.75
                                                                {
                                                                    \combine
                                                                    \accidental #1/4
                                                                    \raise #-2 \accidental #1/4
                                                                }
                                                            }
                                        \pitchedTrill
                                        <
                                            \tweak style #'harmonic-mixed
                                            f''
                                            \tweak style #'harmonic-mixed
                                            cqf'''
                                        >4
                                        - \tenuto
                                        \stopTextSpanOne
                                        \stopTrillSpan
                                        - \tweak X-extent ##f
                                        - \tweak X-offset -5
                                        - \tweak Y-extent ##f
                                        - \tweak Y-offset -0.5
                                        - \tweak padding #12.5
                                        - \abjad-solid-line-with-arrow
                                        - \tweak bound-details.left.text \markup \concat { \tremolo-moderato \hspace #0.5 }
                                        - \tweak bound-details.right.text \tremolo-largo
                                        - \tweak bound-details.right.padding 2
                                        \startTextSpanOne
                                        \startTrillSpan bqs''
                                        \once \override TrillPitchHead.stencil = #ly:text-interface::print
                                        \once \override TrillPitchHead.text = \markup {
                                                                \fontsize #-1.75
                                                                {
                                                                    \combine
                                                                    \musicglyph "noteheads.s0harmonic"
                                                                    \raise #-2 \musicglyph "noteheads.s0harmonic"
                                                                }
                                                            }
                                        \once \override TrillPitchAccidental.stencil = #ly:text-interface::print
                                        \once \override TrillPitchAccidental.text = \markup {
                                                                \fontsize #-1.75
                                                                {
                                                                    \combine
                                                                    \accidental #1/4
                                                                    \raise #-2 \accidental #1/4
                                                                }
                                                            }
                                        \pitchedTrill
                                        <
                                            \tweak style #'harmonic
                                            f''
                                            \tweak style #'harmonic
                                            cqf'''
                                        >8
                                        - \tenuto
                                        \stopTextSpanOne
                                        \stopTrillSpan
                                        \startTrillSpan bqs''
                                    }
                                    r4.
                                    \stopTrillSpan
                                    r4.
                                    r4.
                                    c'4.
                                    c'4.
                                    ~
                                    c'4
                                    c'4
                                    c'8
                                    c'8
                                    c'8
                                    ~
                                    c'8
                                    c'4.
                                }
                            }
                        }
                        \tag #'voice3
                        {
                            \context Staff = "bassclarinet staff"
                            {
                                \context Voice = "bassclarinet voice"
                                {
                                    <<
                                        \context Voice = "teeth voice 1"
                                        {
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Bass Clarinet }
                                              %! +SCORE
                                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Bcl. }
                                            \voiceTwo
                                            \override Voice.TupletBracket.outside-staff-priority = #500
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            \afterGrace
                                            e'''2
                                            \pp
                                            ^ \tenuto
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            - \tweak padding #8.5
                                            - \abjad-dashed-line-with-hook
                                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Teeth on reed } \hspace #0.5 }
                                            - \tweak bound-details.right.padding -2
                                            \startTextSpan
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override RepeatTie.transparent = ##t
                                                \once \override Beam.stencil = ##f
                                                \once \override Flag.stencil = ##f
                                                \once \override Dots.stencil = ##f
                                                \once \override Tie.stencil = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \once \override Stem.stencil = ##f
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                e'''16
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 9/8
                                            {
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                e'''8.
                                                ^ \tenuto
                                                [
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                ^ (
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                e'''16
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                e'''16
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                e'''8
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                \afterGrace
                                                e'''16
                                                ]
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override RepeatTie.transparent = ##t
                                                    \once \override Beam.stencil = ##f
                                                    \once \override Flag.stencil = ##f
                                                    \once \override Dots.stencil = ##f
                                                    \once \override Tie.stencil = ##f
                                                    \once \override NoteHead.duration-log = 2
                                                    \once \override Stem.stencil = ##f
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    e'''16
                                                    )
                                                }
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 10/8
                                            {
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                e'''16.
                                                ^ \tenuto
                                                [
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                ^ (
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                e'''32
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                e'''32
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                e'''32
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                e'''16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''16
                                            ]
                                            ~
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''32
                                            [
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''32
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''16
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''32
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            \afterGrace
                                            e'''32
                                            ]
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override RepeatTie.transparent = ##t
                                                \once \override Beam.stencil = ##f
                                                \once \override Flag.stencil = ##f
                                                \once \override Dots.stencil = ##f
                                                \once \override Tie.stencil = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \once \override Stem.stencil = ##f
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                e'''16
                                                )
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''16.
                                            ^ \tenuto
                                            [
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ^ (
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \set stemLeftBeamCount = 3
                                            \set stemRightBeamCount = 1
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''32
                                            ~
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 3
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''32
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''32
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''32
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \set stemLeftBeamCount = 3
                                            \set stemRightBeamCount = 1
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''32
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 3
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''32
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \set stemLeftBeamCount = 2
                                            \set stemRightBeamCount = 1
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''16.
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 3
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''32
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''16
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            \afterGrace
                                            e'''32
                                            ]
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override RepeatTie.transparent = ##t
                                                \once \override Beam.stencil = ##f
                                                \once \override Flag.stencil = ##f
                                                \once \override Dots.stencil = ##f
                                                \once \override Tie.stencil = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \once \override Stem.stencil = ##f
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                e'''16
                                                )
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''16
                                            ^ \tenuto
                                            [
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ^ (
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''16
                                            ~
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''8
                                            ]
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''16
                                            [
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''16
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            \afterGrace
                                            e'''8
                                            ]
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override RepeatTie.transparent = ##t
                                                \once \override Beam.stencil = ##f
                                                \once \override Flag.stencil = ##f
                                                \once \override Dots.stencil = ##f
                                                \once \override Tie.stencil = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \once \override Stem.stencil = ##f
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                e'''16
                                                )
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            e'''8.
                                            ^ \tenuto
                                            - \tweak Beam.positions #'(-8 . -8)
                                            [
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ^ (
                                            \once \override Dots.staff-position = #2
                                            \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.no-ledgers = ##t
                                            \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                            \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                            \afterGrace
                                            e'''8.
                                            ]
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override RepeatTie.transparent = ##t
                                                \once \override Beam.stencil = ##f
                                                \once \override Flag.stencil = ##f
                                                \once \override Dots.stencil = ##f
                                                \once \override Tie.stencil = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \once \override Stem.stencil = ##f
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                e'''16
                                                )
                                            }
                                            \times 2/3
                                            {
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                e'''8
                                                ^ \tenuto
                                                [
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                ^ (
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                e'''8
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.stencil = #(lambda (grob) (let ((dur (ly:grob-property grob 'duration-log))) (if (= dur 0) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bb)) (if (= dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0bc)) (if (> dur 1) (grob-interpret-markup grob (markup #:ekmelos-char #xe0be)))))))
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.stem-attachment = #'(0 . 0.75)
                                                \once \override Staff.AccidentalPlacement.right-padding = #0.6
                                                \afterGrace
                                                e'''8
                                                ]
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override RepeatTie.transparent = ##t
                                                    \once \override Beam.stencil = ##f
                                                    \once \override Flag.stencil = ##f
                                                    \once \override Dots.stencil = ##f
                                                    \once \override Tie.stencil = ##f
                                                    \once \override NoteHead.duration-log = 2
                                                    \once \override Stem.stencil = ##f
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    e'''16
                                                    )
                                                    \stopTextSpan
                                                }
                                            }
                                        }
                                        \context Voice = "fingering voice 1"
                                        {
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \voiceOne
                                            \override Voice.Accidental.color = #(x11-color 'LightSlateBlue)
                                            \override Voice.Beam.stencil = ##f
                                            \override Voice.Dots.color = #(x11-color 'LightSlateBlue)
                                            \override Voice.Flag.stencil = ##f
                                            \override Voice.Glissando.color = #(x11-color 'LightSlateBlue)
                                            \override Voice.NoteHead.color = #(x11-color 'LightSlateBlue)
                                            \override Voice.NoteHead.layer = 1000
                                            \override Voice.Rest.transparent = ##t
                                            \override Voice.Stem.stencil = ##f
                                            \override Voice.Tie.stencil = ##f
                                            \override Voice.TupletNumber.stencil = ##f
                                            \override Voice.TupletBracket.stencil = ##f
                                            \afterGrace
                                            cs2
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                cs16
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 9/8
                                            {
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                b8.
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    b16
                                                }
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                c16
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    c16
                                                }
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                bf16
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    bf16
                                                }
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                d8
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    d16
                                                }
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                bf16
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    bf16
                                                }
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 10/8
                                            {
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                c16.
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    c16
                                                }
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                fs32
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    fs16
                                                }
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                bf32
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    bf16
                                                }
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                af32
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    af16
                                                }
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                b16
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    b16
                                                }
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            fs16
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                            \once \override Dots.staff-position = #2
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            \afterGrace
                                            fs32
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                fs16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            cs32
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                cs16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            fs16
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                fs16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            b32
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                b16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            g32
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                g16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            c16.
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                c16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            a32
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                            \once \override Dots.staff-position = #2
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            \afterGrace
                                            a32
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                a16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            bf32
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                bf16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            af32
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                af16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            a32
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                a16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            bf32
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                bf16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            a16.
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                a16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            af32
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                af16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            b16
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                b16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            a32
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                a16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            cs16
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                cs16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            bf16
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                            \once \override Dots.staff-position = #2
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            \afterGrace
                                            bf8
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                bf16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            b16
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                b16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            c16
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                c16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            b8
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                b16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            bf8.
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                bf16
                                            }
                                            \once \override Dots.staff-position = #2
                                            \once \override Voice.NoteHead.transparent = ##f
                                            \once \override NoteHead.duration-log = 2
                                            \afterGrace
                                            c8.
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            {
                                                \once \override Accidental.stencil = ##f
                                                \once \override Dots.staff-position = #2
                                                \once \override NoteHead.no-ledgers = ##t
                                                \once \override NoteHead.transparent = ##t
                                                  %! abjad.glissando(1)
                                                \hide NoteHead
                                                  %! abjad.glissando(1)
                                                \override Accidental.stencil = ##f
                                                  %! abjad.glissando(1)
                                                \override NoteColumn.glissando-skip = ##t
                                                  %! abjad.glissando(1)
                                                \override NoteHead.no-ledgers = ##t
                                                  %! abjad.glissando(6)
                                                \revert Accidental.stencil
                                                  %! abjad.glissando(6)
                                                \revert NoteColumn.glissando-skip
                                                  %! abjad.glissando(6)
                                                \revert NoteHead.no-ledgers
                                                  %! abjad.glissando(6)
                                                \undo \hide NoteHead
                                                c16
                                            }
                                            \times 2/3
                                            {
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                b8
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    b16
                                                }
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                d8
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    d16
                                                }
                                                \once \override Dots.staff-position = #2
                                                \once \override Voice.NoteHead.transparent = ##f
                                                \once \override NoteHead.duration-log = 2
                                                \afterGrace
                                                a8
                                                  %! abjad.glissando(7)
                                                - \abjad-zero-padding-glissando
                                                  %! abjad.glissando(7)
                                                \glissando
                                                {
                                                    \once \override Accidental.stencil = ##f
                                                    \once \override Dots.staff-position = #2
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override NoteHead.transparent = ##t
                                                      %! abjad.glissando(1)
                                                    \hide NoteHead
                                                      %! abjad.glissando(1)
                                                    \override Accidental.stencil = ##f
                                                      %! abjad.glissando(1)
                                                    \override NoteColumn.glissando-skip = ##t
                                                      %! abjad.glissando(1)
                                                    \override NoteHead.no-ledgers = ##t
                                                      %! abjad.glissando(6)
                                                    \revert Accidental.stencil
                                                      %! abjad.glissando(6)
                                                    \revert NoteColumn.glissando-skip
                                                      %! abjad.glissando(6)
                                                    \revert NoteHead.no-ledgers
                                                      %! abjad.glissando(6)
                                                    \undo \hide NoteHead
                                                    a16
                                                }
                                            }
                                        }
                                    >>
                                    \oneVoice
                                    \override Dots.staff-position = #2
                                    dqf4
                                    \p
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    cqs8
                                      %! abjad.glissando(7)
                                    - \abjad-zero-padding-glissando
                                      %! abjad.glissando(7)
                                    \glissando
                                    ~
                                      %! abjad.glissando(1)
                                    \hide NoteHead
                                      %! abjad.glissando(1)
                                    \override Accidental.stencil = ##f
                                      %! abjad.glissando(1)
                                    \override NoteColumn.glissando-skip = ##t
                                      %! abjad.glissando(1)
                                    \override NoteHead.no-ledgers = ##t
                                    \override Staff.Stem.stemlet-length = 0.75
                                    cqs16
                                    [
                                      %! abjad.glissando(6)
                                    \revert Accidental.stencil
                                      %! abjad.glissando(6)
                                    \revert NoteColumn.glissando-skip
                                      %! abjad.glissando(6)
                                    \revert NoteHead.no-ledgers
                                      %! abjad.glissando(6)
                                    \undo \hide NoteHead
                                    dqf16
                                      %! abjad.glissando(7)
                                    - \abjad-zero-padding-glissando
                                      %! abjad.glissando(7)
                                    \glissando
                                    ~
                                      %! abjad.glissando(1)
                                    \hide NoteHead
                                      %! abjad.glissando(1)
                                    \override Accidental.stencil = ##f
                                      %! abjad.glissando(1)
                                    \override NoteColumn.glissando-skip = ##t
                                      %! abjad.glissando(1)
                                    \override NoteHead.no-ledgers = ##t
                                    dqf8
                                      %! abjad.glissando(6)
                                    \revert Accidental.stencil
                                      %! abjad.glissando(6)
                                    \revert NoteColumn.glissando-skip
                                      %! abjad.glissando(6)
                                    \revert NoteHead.no-ledgers
                                      %! abjad.glissando(6)
                                    \undo \hide NoteHead
                                    \revert Staff.Stem.stemlet-length
                                    cqs8
                                    ]
                                      %! abjad.glissando(7)
                                    - \abjad-zero-padding-glissando
                                      %! abjad.glissando(7)
                                    \glissando
                                    ~
                                      %! abjad.glissando(1)
                                    \hide NoteHead
                                      %! abjad.glissando(1)
                                    \override Accidental.stencil = ##f
                                      %! abjad.glissando(1)
                                    \override NoteColumn.glissando-skip = ##t
                                      %! abjad.glissando(1)
                                    \override NoteHead.no-ledgers = ##t
                                    cqs8
                                      %! abjad.glissando(6)
                                    \revert Accidental.stencil
                                      %! abjad.glissando(6)
                                    \revert NoteColumn.glissando-skip
                                      %! abjad.glissando(6)
                                    \revert NoteHead.no-ledgers
                                      %! abjad.glissando(6)
                                    \undo \hide NoteHead
                                    \afterGrace
                                    dqf4
                                    (
                                    - \abjad-zero-padding-glissando
                                    \glissando
                                    {
                                        \revert Dots.staff-position
                                        \once \override Flag.stroke-style = #"grace"
                                        cqs16
                                        )
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        c'16
                                        c'16.
                                        c'32
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 3/4
                                    {
                                        c'16
                                        c'32
                                        c'16.
                                        c'32
                                        c'32
                                    }
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 10/8
                                    {
                                        c'8
                                        c'16
                                        c'16
                                        c'8.
                                        c'16
                                    }
                                    c'8
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    ~
                                    c'8
                                    c'32.
                                    c'64
                                    c'64
                                    c'64
                                    ~
                                    c'64
                                    c'64
                                    c'8
                                    ~
                                    c'16
                                    c'16
                                    c'16
                                    c'16
                                    c'8
                                }
                            }
                        }
                    >>
                }
                \tag #'group3
                {
                    \context GrandStaff = "sub group 2"
                    <<
                        \tag #'voice4
                        {
                            \context Staff = "percussion 1 staff"
                            {
                                \context Voice = "percussion 1 voice"
                                {
                                    <<
                                        \context Voice = "ricochet 4 lower voice"
                                        {
                                            \override Dots.staff-position = #2
                                            \override Accidental.stencil = ##f
                                            \override Staff.BarLine.bar-extent = #'(-4.5 . 4.5)
                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                            \override Staff.Clef.text = \bow-clef
                                            \override Glissando.bound-details.left.padding = #0.5
                                            \override Glissando.bound-details.right.padding = #0.5
                                            \override Staff.NoteHead.no-ledgers = ##t
                                            \staff-line-count 3
                                            \override Staff.StaffSymbol.line-positions = #'(9 0 -9)
                                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Percussion I }
                                              %! +SCORE
                                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Perc. I }
                                            \voiceTwo
                                            \override Voice.TupletBracket.direction = #UP
                                            \override Voice.TupletBracket.outside-staff-priority = #500
                                            \clef "treble"
                                            c'''4
                                            _ #(make-dynamic-script
                                                (markup
                                                    #:whiteout
                                                    #:line (
                                                        #:general-align Y -2 #:normal-text #:larger "“"
                                                        #:hspace -0.1
                                                        #:dynamic "pp"
                                                        #:hspace -0.25
                                                        #:general-align Y -2 #:normal-text #:larger "”"
                                                        )
                                                    )
                                                )
                                            _ \markup {
                                                                \score {
                                                                    \new Staff \with {
                                                                      \remove "Time_signature_engraver"
                                                                    }
                                                                    {
                                                                        \clef "treble"
                                                                        \override Staff.Stem.stencil = ##f
                                                                        \override Staff.Flag.stencil = ##f
                                                                        \override Staff.Dots.stencil = ##f
                                                                        b'64
                                                                    }
                                                                    \layout {
                                                                      ragged-right = ##t
                                                                      indent = 0\cm
                                                                    }
                                                                  }
                                                                \fontsize #10
                                                                \override #'(font-name . "ekmelos")
                                                                \raise #-1.5
                                                                {
                                                                    \char ##xeb72
                                                                }
                                                            }
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            - \tweak padding #13
                                            - \abjad-dashed-line-with-hook
                                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { w/ bow, CLT } \hspace #0.5 }
                                            - \tweak bound-details.right.padding -1
                                            \startTextSpan
                                            d''4
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''8.
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            c'''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            f''8
                                            ]
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            f''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            c'''8
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            f''8
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            ]
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            c'''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            f''8
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            f''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            f''16
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \set stemLeftBeamCount = 2
                                            \set stemRightBeamCount = 1
                                            c'''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                \set stemLeftBeamCount = 1
                                                \set stemRightBeamCount = 2
                                                a''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                a''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 3
                                            c'''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            a''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \set stemLeftBeamCount = 3
                                            \set stemRightBeamCount = 1
                                            a''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 4/5
                                            {
                                                \set stemLeftBeamCount = 1
                                                \set stemRightBeamCount = 3
                                                c'''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                a''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                a''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''32
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \times 2/3
                                            {
                                                a''16
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                a''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 2
                                            c'''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            f''16
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                c'''8
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                d''8
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''8
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            d''8.
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''8.
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                \override Voice.NoteHead.no-ledgers = ##t
                                                f''8
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''8
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                f''8
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                {
                                                    \once \override Stem.stencil = ##f
                                                    \once \override Flag.stencil = ##f
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override Accidental.stencil = ##f
                                                    \revert Dots.staff-position
                                                    \once \override NoteHead.transparent = ##t
                                                    c'''16
                                                    \stopTextSpan
                                                }
                                            }
                                        }
                                        \context Voice = "ricochet 4 upper voice"
                                        {
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \voiceOne
                                                \override Voice.TupletNumber.stencil = ##f
                                                \override Voice.TupletBracket.stencil = ##f
                                                \override Voice.Rest.transparent = ##t
                                                \override Voice.Accidental.stencil = ##f
                                                \override Voice.NoteHead.transparent = ##t
                                                \override Voice.NoteHead.no-ledgers = ##t
                                                \override Voice.Dots.stencil = ##f
                                                \override Voice.Flag.stencil = ##f
                                                \once \override Beam.grow-direction = #right
                                                c'''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                c'''64 * 21/16
                                                c'''64 * 13/16
                                                ]
                                            }
                                            s1 * 3/16
                                            s1 * 1/4
                                            s1 * 3/16
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            \times 2/3
                                            {
                                                s1 * 1/16
                                                s1 * 1/16
                                                s1 * 1/16
                                            }
                                            s1 * 1/32
                                            s1 * 1/32
                                            s1 * 1/32
                                            s1 * 1/32
                                            \times 4/5
                                            {
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                            }
                                            \times 2/3
                                            {
                                                s1 * 1/16
                                                s1 * 1/16
                                                s1 * 1/16
                                            }
                                            s1 * 1/16
                                            s1 * 1/16
                                            \times 2/3
                                            {
                                                s1 * 1/8
                                                s1 * 1/8
                                                s1 * 1/8
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                d''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                d''64 * 21/16
                                                d''64 * 13/16
                                                ]
                                            }
                                            s1 * 1/8
                                            s1 * 3/16
                                            \times 2/3
                                            {
                                                s1 * 1/8
                                                s1 * 1/8
                                                s1 * 1/8
                                            }
                                        }
                                    >>
                                    \oneVoice
                                    r4.
                                    \revert Accidental.stencil
                                    \revert Staff.Clef.stencil
                                    \revert Glissando.bound-details.left.padding
                                    \revert Glissando.bound-details.right.padding
                                    \revert Staff.NoteHead.no-ledgers
                                    \revert Staff.StaffSymbol.line-positions
                                    \staff-line-count 5
                                    r4.
                                    \revert Staff.BarLine.bar-extent
                                    r4.
                                    c'32.
                                    c'32.
                                    c'32.
                                    c'32.
                                    c'16.
                                    c'16.
                                    c'8
                                    c'8
                                    c'8.
                                    c'8.
                                    c'4
                                    c'4.
                                    ~
                                    c'4
                                    c'8
                                    c'8
                                }
                            }
                        }
                        \tag #'voice5
                        {
                            \context Staff = "percussion 2 staff"
                            {
                                \context Voice = "percussion 2 voice"
                                {
                                    <<
                                        \context Voice = "ricochet 3 lower voice"
                                        {
                                            \override Dots.staff-position = #2
                                            \override Accidental.stencil = ##f
                                            \override Staff.BarLine.bar-extent = #'(-4.5 . 4.5)
                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                            \override Staff.Clef.text = \bow-clef
                                            \override Glissando.bound-details.left.padding = #0.5
                                            \override Glissando.bound-details.right.padding = #0.5
                                            \override Staff.NoteHead.no-ledgers = ##t
                                            \staff-line-count 3
                                            \override Staff.StaffSymbol.line-positions = #'(9 0 -9)
                                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Percussion II }
                                              %! +SCORE
                                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Perc. II }
                                            \voiceTwo
                                            \override Voice.TupletBracket.direction = #UP
                                            \override Voice.TupletBracket.outside-staff-priority = #500
                                            \clef "treble"
                                            c'''4
                                            _ #(make-dynamic-script
                                                (markup
                                                    #:whiteout
                                                    #:line (
                                                        #:general-align Y -2 #:normal-text #:larger "“"
                                                        #:hspace -0.1
                                                        #:dynamic "pp"
                                                        #:hspace -0.25
                                                        #:general-align Y -2 #:normal-text #:larger "”"
                                                        )
                                                    )
                                                )
                                            _ \markup {
                                                                \score {
                                                                    \new Staff \with {
                                                                      \remove "Time_signature_engraver"
                                                                    }
                                                                    {
                                                                        \clef "treble"
                                                                        \override Staff.Stem.stencil = ##f
                                                                        \override Staff.Flag.stencil = ##f
                                                                        \override Staff.Dots.stencil = ##f
                                                                        f64
                                                                    }
                                                                    \layout {
                                                                      ragged-right = ##t
                                                                      indent = 0\cm
                                                                    }
                                                                  }
                                                                \fontsize #10
                                                                \override #'(font-name . "ekmelos")
                                                                \raise #-6.5
                                                                {
                                                                    \char ##xeb72
                                                                }
                                                            }
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            - \tweak padding #13
                                            - \abjad-dashed-line-with-hook
                                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { w/ bow, CLT } \hspace #0.5 }
                                            - \tweak bound-details.right.padding -1
                                            \startTextSpan
                                            \sustainOn
                                            d''4
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''8.
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            c'''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            f''8
                                            ]
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            f''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            c'''8
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            f''8
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            ]
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            c'''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            f''8
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            f''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            f''16
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \set stemLeftBeamCount = 2
                                            \set stemRightBeamCount = 1
                                            c'''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                \set stemLeftBeamCount = 1
                                                \set stemRightBeamCount = 2
                                                a''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                a''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 3
                                            c'''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            a''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \set stemLeftBeamCount = 3
                                            \set stemRightBeamCount = 1
                                            a''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 4/5
                                            {
                                                \set stemLeftBeamCount = 1
                                                \set stemRightBeamCount = 3
                                                c'''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                a''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                a''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''32
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \times 2/3
                                            {
                                                a''16
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                a''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 2
                                            c'''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            f''16
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                c'''8
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                d''8
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''8
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            d''8.
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''8.
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                \override Voice.NoteHead.no-ledgers = ##t
                                                f''8
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''8
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                f''8
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                {
                                                    \once \override Stem.stencil = ##f
                                                    \once \override Flag.stencil = ##f
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override Accidental.stencil = ##f
                                                    \revert Dots.staff-position
                                                    \once \override NoteHead.transparent = ##t
                                                    c'''16
                                                    \stopTextSpan
                                                    \sustainOff
                                                }
                                            }
                                        }
                                        \context Voice = "ricochet 3 upper voice"
                                        {
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \voiceOne
                                                \override Voice.TupletNumber.stencil = ##f
                                                \override Voice.TupletBracket.stencil = ##f
                                                \override Voice.Rest.transparent = ##t
                                                \override Voice.Accidental.stencil = ##f
                                                \override Voice.NoteHead.transparent = ##t
                                                \override Voice.NoteHead.no-ledgers = ##t
                                                \override Voice.Dots.stencil = ##f
                                                \override Voice.Flag.stencil = ##f
                                                \once \override Beam.grow-direction = #right
                                                c'''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                c'''64 * 21/16
                                                c'''64 * 13/16
                                                ]
                                            }
                                            s1 * 3/16
                                            s1 * 1/4
                                            s1 * 3/16
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            \times 2/3
                                            {
                                                s1 * 1/16
                                                s1 * 1/16
                                                s1 * 1/16
                                            }
                                            s1 * 1/32
                                            s1 * 1/32
                                            s1 * 1/32
                                            s1 * 1/32
                                            \times 4/5
                                            {
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                            }
                                            \times 2/3
                                            {
                                                s1 * 1/16
                                                s1 * 1/16
                                                s1 * 1/16
                                            }
                                            s1 * 1/16
                                            s1 * 1/16
                                            \times 2/3
                                            {
                                                s1 * 1/8
                                                s1 * 1/8
                                                s1 * 1/8
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                d''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                d''64 * 21/16
                                                d''64 * 13/16
                                                ]
                                            }
                                            s1 * 1/8
                                            s1 * 3/16
                                            \times 2/3
                                            {
                                                s1 * 1/8
                                                s1 * 1/8
                                                s1 * 1/8
                                            }
                                        }
                                    >>
                                    \oneVoice
                                    r4.
                                    \revert Accidental.stencil
                                    \revert Staff.Clef.stencil
                                    \revert Glissando.bound-details.left.padding
                                    \revert Glissando.bound-details.right.padding
                                    \revert Staff.NoteHead.no-ledgers
                                    \revert Staff.StaffSymbol.line-positions
                                    \staff-line-count 5
                                    r4.
                                    \revert Staff.BarLine.bar-extent
                                    \override TupletNumber.text = \markup \scale #'(0.75 . 0.75) \score
                                        {
                                            \context Score = "Score"
                                            \with
                                            {
                                                \override SpacingSpanner.spacing-increment = 0.5
                                                proportionalNotationDuration = ##f
                                            }
                                            <<
                                                \context RhythmicStaff = "Rhythmic_Staff"
                                                \with
                                                {
                                                    \remove Time_signature_engraver
                                                    \remove Staff_symbol_engraver
                                                    \override Stem.direction = #up
                                                    \override Stem.length = 5
                                                    \override TupletBracket.bracket-visibility = ##t
                                                    \override TupletBracket.direction = #up
                                                    \override TupletBracket.minimum-length = 4
                                                    \override TupletBracket.padding = 1.25
                                                    \override TupletBracket.shorten-pair = #'(-1 . -1.5)
                                                    \override TupletBracket.springs-and-rods = #ly:spanner::set-spacing-rods
                                                    \override TupletNumber.font-size = 0
                                                    \override TupletNumber.text = #tuplet-number::calc-fraction-text
                                                    tupletFullLength = ##t
                                                }
                                                {
                                                    c'4.
                                                }
                                            >>
                                            \layout
                                            {
                                                indent = 0
                                                ragged-right = ##t
                                            }
                                        }
                                    \times 2/3
                                    {
                                        \set fontSize = #-3
                                        \my-hack-slash
                                        \override Staff.Beam.beam-thickness = #0.45
                                        \set stemLeftBeamCount = 0
                                        \set stemRightBeamCount = 1
                                        \override Staff.Stem.stemlet-length = 0.75
                                        ef'64
                                        \ff
                                        ^ \markup \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { w/ soft yarn mallets }
                                        [
                                        (
                                        \>
                                        \sustainOn
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'''64
                                        \pp
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'''64
                                        \pp
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'''64
                                        \pp
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'64
                                        \ff
                                        \>
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef'''64
                                        \pp
                                        \<
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        a''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        ef''64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 1
                                        b'64
                                        \set stemLeftBeamCount = 1
                                        \set stemRightBeamCount = 0
                                        \revert Staff.Stem.stemlet-length
                                        a'64
                                        \ff
                                        )
                                        \sustainOff
                                        ]
                                        \set fontSize = #-1
                                        \revert Staff.Beam.beam-thickness
                                    }
                                    \revert TupletNumber.text
                                    c'32.
                                    c'32.
                                    c'32.
                                    c'32.
                                    c'16.
                                    c'16.
                                    c'8
                                    c'8
                                    c'8.
                                    c'8.
                                    c'4
                                    c'8
                                    c'8
                                    c'8
                                    ~
                                    c'2
                                }
                            }
                        }
                    >>
                }
                \tag #'voice6
                {
                    \context Staff = "guitar staff"
                    {
                        \context Voice = "guitar voice"
                        {
                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Guitar }
                              %! +SCORE
                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Guit. }
                            c'2
                            c'4.
                            ~
                            c'8.
                            c'4.
                            ~
                            c'8.
                            c'2
                            c'2
                            c'4.
                            \times 2/3
                            {
                                c'4
                                c'8
                            }
                            r4.
                            r4.
                            r4.
                            c'4.
                            c'4.
                            ~
                            c'4
                            c'4
                            c'8
                            c'4
                            c'4.
                            c'8
                        }
                    }
                }
                \tag #'voice7
                {
                    \context Staff = "harp staff"
                    {
                        \context Voice = "harp voice"
                        {
                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Harp }
                              %! +SCORE
                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Hp. }
                            c'2
                            c'4.
                            ~
                            c'8.
                            c'4.
                            ~
                            c'8.
                            c'2
                            c'2
                            c'4.
                            \times 2/3
                            {
                                c'4
                                c'8
                            }
                            r4.
                            r4.
                            r4.
                            c'4.
                            ~
                            c'4.
                            c'4
                            ~
                            c'4
                            c'8
                            c'4
                            c'2
                        }
                    }
                }
                \tag #'group4
                {
                    \context GrandStaff = "sub group 3"
                    <<
                        \tag #'voice8
                        {
                            \context Staff = "piano 1 staff"
                            {
                                \context Voice = "piano 1 voice"
                                {
                                    \set GrandStaff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Piano }
                                      %! +SCORE
                                    \set GrandStaff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Pno. }
                                    r2
                                    r4.
                                    r8.
                                    r4.
                                    r8.
                                    r2
                                    r2
                                    r4.
                                    r4
                                    r4.
                                    r4.
                                    r4.
                                    r4.
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r2
                                }
                            }
                        }
                        \tag #'voice9
                        {
                            \context Staff = "piano 2 staff"
                            {
                                \context Voice = "piano 2 voice"
                                {
                                    r2
                                    r4.
                                    r8.
                                    r4.
                                    r8.
                                    r2
                                    r2
                                    r4.
                                    r4
                                    r4.
                                    r4.
                                    r4.
                                    r4.
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r2
                                }
                            }
                        }
                    >>
                }
                \tag #'group5
                {
                    \context GrandStaff = "sub group 4"
                    <<
                        \tag #'voice10
                        {
                            \context Staff = "violin staff"
                            {
                                \context Voice = "violin voice"
                                {
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Violin }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vn. }
                                    r2
                                    r4.
                                    r8.
                                    r4.
                                    r8.
                                    r2
                                    r2
                                    r4.
                                    r4
                                    <a'! aqs'!>4.
                                    \f
                                    - \tweak padding #6.75
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Senza vib. } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -2.5
                                    \startTextSpan
                                    ~
                                    <a' aqs'>4.
                                    ~
                                    \afterGrace
                                    <a' aqs'>4.
                                    {
                                        \once \override Stem.stencil = ##f
                                        \once \override Flag.stencil = ##f
                                        \once \override NoteHead.no-ledgers = ##t
                                        \once \override Accidental.stencil = ##f
                                        \once \override NoteHead.transparent = ##t
                                        c'16
                                        ^ \stop-on-string
                                        \stopTextSpan
                                    }
                                    r4.
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r2
                                }
                            }
                        }
                        \tag #'voice11
                        {
                            \context Staff = "viola staff"
                            {
                                \context Voice = "viola voice"
                                {
                                    \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Viola }
                                      %! +SCORE
                                    \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vla. }
                                    \clef "alto"
                                    r2
                                    r4.
                                    r8.
                                    r4.
                                    r8.
                                    r2
                                    r2
                                    r4.
                                    r4
                                    <
                                        \tweak Accidental.stencil #ly:text-interface::print
                                        \tweak Accidental.text \one-eighth-flat-markup
                                        af'!
                                        a'!
                                    >4.
                                    \f
                                    - \tweak padding #6
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { Senza vib. } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -2.5
                                    \startTextSpan
                                    ~
                                    <
                                        \tweak Accidental.stencil #ly:text-interface::print
                                        \tweak Accidental.text \one-eighth-flat-markup
                                        af'
                                        a'
                                    >4.
                                    ~
                                    \afterGrace
                                    <
                                        \tweak Accidental.stencil #ly:text-interface::print
                                        \tweak Accidental.text \one-eighth-flat-markup
                                        af'
                                        a'
                                    >4.
                                    {
                                        \once \override Stem.stencil = ##f
                                        \once \override Flag.stencil = ##f
                                        \once \override NoteHead.no-ledgers = ##t
                                        \once \override Accidental.stencil = ##f
                                        \once \override NoteHead.transparent = ##t
                                        c'16
                                        ^ \stop-on-string
                                        \stopTextSpan
                                    }
                                    r4.
                                    r4.
                                    r4
                                    r4.
                                    r4
                                    r2
                                }
                            }
                        }
                        \tag #'voice12
                        {
                            \context Staff = "cello staff"
                            {
                                \context Voice = "cello voice"
                                {
                                    <<
                                        \context Voice = "ricochet 2 lower voice"
                                        {
                                            \override Dots.staff-position = #2
                                            \override Accidental.stencil = ##f
                                            \override Staff.BarLine.bar-extent = #'(-4.5 . 4.5)
                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                            \override Staff.Clef.text = \bow-clef
                                            \override Glissando.bound-details.left.padding = #0.5
                                            \override Glissando.bound-details.right.padding = #0.5
                                            \override Staff.NoteHead.no-ledgers = ##t
                                            \staff-line-count 3
                                            \override Staff.StaffSymbol.line-positions = #'(9 0 -9)
                                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Violoncello }
                                              %! +SCORE
                                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Vc. }
                                            \voiceTwo
                                            \override Voice.TupletBracket.direction = #UP
                                            \override Voice.TupletBracket.outside-staff-priority = #500
                                            \clef "treble"
                                            c'''4
                                            _ #(make-dynamic-script
                                                (markup
                                                    #:whiteout
                                                    #:line (
                                                        #:general-align Y -2 #:normal-text #:larger "“"
                                                        #:hspace -0.4
                                                        #:dynamic "fff"
                                                        #:hspace -0.2
                                                        #:general-align Y -2 #:normal-text #:larger "”"
                                                        )
                                                    )
                                                )
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            - \tweak padding #13
                                            - \abjad-dashed-line-with-hook
                                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { On the side of the bridge } \hspace #0.5 }
                                            - \tweak bound-details.right.padding -1
                                            \startTextSpan
                                            g''4
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''8.
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            c'''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            a''8
                                            ]
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            a''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            c'''8
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            a''8
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            ]
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            c'''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            a''8
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            a''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            a''16
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \set stemLeftBeamCount = 2
                                            \set stemRightBeamCount = 1
                                            c'''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                \set stemLeftBeamCount = 1
                                                \set stemRightBeamCount = 2
                                                b''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                b''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 3
                                            c'''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            b''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \set stemLeftBeamCount = 3
                                            \set stemRightBeamCount = 1
                                            b''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 4/5
                                            {
                                                \set stemLeftBeamCount = 1
                                                \set stemRightBeamCount = 3
                                                c'''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                b''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                b''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''32
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \times 2/3
                                            {
                                                b''16
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                b''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 2
                                            c'''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            a''16
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                c'''8
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                g''8
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''8
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            g''8.
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''8.
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                \override Voice.NoteHead.no-ledgers = ##t
                                                a''8
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''8
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                a''8
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                {
                                                    \once \override Stem.stencil = ##f
                                                    \once \override Flag.stencil = ##f
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override Accidental.stencil = ##f
                                                    \revert Dots.staff-position
                                                    \once \override NoteHead.transparent = ##t
                                                    c'''16
                                                    \stopTextSpan
                                                }
                                            }
                                        }
                                        \context Voice = "ricochet 2 upper voice"
                                        {
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \voiceOne
                                                \override Voice.TupletNumber.stencil = ##f
                                                \override Voice.TupletBracket.stencil = ##f
                                                \override Voice.Rest.transparent = ##t
                                                \override Voice.Accidental.stencil = ##f
                                                \override Voice.NoteHead.transparent = ##t
                                                \override Voice.NoteHead.no-ledgers = ##t
                                                \override Voice.Dots.stencil = ##f
                                                \override Voice.Flag.stencil = ##f
                                                \once \override Beam.grow-direction = #right
                                                c'''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                c'''64 * 21/16
                                                c'''64 * 13/16
                                                ]
                                            }
                                            s1 * 3/16
                                            s1 * 1/4
                                            s1 * 3/16
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            \times 2/3
                                            {
                                                s1 * 1/16
                                                s1 * 1/16
                                                s1 * 1/16
                                            }
                                            s1 * 1/32
                                            s1 * 1/32
                                            s1 * 1/32
                                            s1 * 1/32
                                            \times 4/5
                                            {
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                            }
                                            \times 2/3
                                            {
                                                s1 * 1/16
                                                s1 * 1/16
                                                s1 * 1/16
                                            }
                                            s1 * 1/16
                                            s1 * 1/16
                                            \times 2/3
                                            {
                                                s1 * 1/8
                                                s1 * 1/8
                                                s1 * 1/8
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                g''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                g''64 * 21/16
                                                g''64 * 13/16
                                                ]
                                                \revert Accidental.stencil
                                                \revert Staff.Clef.stencil
                                                \revert Glissando.bound-details.left.padding
                                                \revert Glissando.bound-details.right.padding
                                                \revert Staff.NoteHead.no-ledgers
                                                \revert Staff.StaffSymbol.line-positions
                                            }
                                            s1 * 1/8
                                            s1 * 3/16
                                            \times 2/3
                                            {
                                                s1 * 1/8
                                                s1 * 1/8
                                                s1 * 1/8
                                            }
                                        }
                                    >>
                                    \oneVoice
                                    \staff-line-count 5
                                    \clef "bass"
                                    <c, a,>4.
                                    \fff
                                    - \tweak padding #7.5
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \box \fontsize #0 { \column { \line { III + IV } \line { Senza vib. }  } } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -2
                                    \startTextSpan
                                    ~
                                    \revert Staff.BarLine.bar-extent
                                    <c, a,>4.
                                    ~
                                    \afterGrace
                                    <c, a,>4.
                                    {
                                        \once \override Stem.stencil = ##f
                                        \once \override Flag.stencil = ##f
                                        \once \override NoteHead.no-ledgers = ##t
                                        \once \override Accidental.stencil = ##f
                                        \once \override NoteHead.transparent = ##t
                                        c'16
                                        _ \stop-on-string
                                        \stopTextSpan
                                    }
                                    c'4
                                    c'8
                                    c'8
                                    \times 4/5
                                    {
                                        c'8
                                        c'8
                                        c'16
                                    }
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'8
                                        c'8
                                    }
                                    c'4
                                    c'4.
                                    ~
                                    c'8
                                    c'8
                                    c'4
                                }
                            }
                        }
                        \tag #'voice13
                        {
                            \context Staff = "contrabass staff"
                            {
                                \context Voice = "contrabass voice"
                                {
                                    <<
                                        \context Voice = "ricochet 1 lower voice"
                                        {
                                            \override Dots.staff-position = #2
                                            \override Accidental.stencil = ##f
                                            \override Staff.BarLine.bar-extent = #'(-4.5 . 4.5)
                                            \override Staff.Clef.stencil = #ly:text-interface::print
                                            \override Staff.Clef.text = \bow-clef
                                            \override Glissando.bound-details.left.padding = #0.5
                                            \override Glissando.bound-details.right.padding = #0.5
                                            \override Staff.NoteHead.no-ledgers = ##t
                                            \staff-line-count 3
                                            \override Staff.StaffSymbol.line-positions = #'(9 0 -9)
                                            \set Staff.instrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book") { Contrabass }
                                              %! +SCORE
                                            \set Staff.shortInstrumentName = \markup \fontsize #2 \override #'(font-name . "Bodoni72 Book Italic") { Cb. }
                                            \voiceTwo
                                            \override Voice.TupletBracket.direction = #UP
                                            \override Voice.TupletBracket.outside-staff-priority = #500
                                            \clef "treble"
                                            c'''4
                                            _ #(make-dynamic-script
                                                (markup
                                                    #:whiteout
                                                    #:line (
                                                        #:general-align Y -2 #:normal-text #:larger "“"
                                                        #:hspace -0.4
                                                        #:dynamic "fff"
                                                        #:hspace -0.2
                                                        #:general-align Y -2 #:normal-text #:larger "”"
                                                        )
                                                    )
                                                )
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            - \tweak padding #13
                                            - \abjad-dashed-line-with-hook
                                            - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \fontsize #0 \box \line { On the side of the bridge } \hspace #0.5 }
                                            - \tweak bound-details.right.padding -1
                                            \startTextSpan
                                            g''4
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''8.
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            c'''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            a''8
                                            ]
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            a''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            c'''8
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            a''8
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            ]
                                              %! abjad.glissando(7)
                                            - \abjad-zero-padding-glissando
                                              %! abjad.glissando(7)
                                            \glissando
                                            ~
                                              %! abjad.glissando(1)
                                            \hide NoteHead
                                              %! abjad.glissando(1)
                                            \override Accidental.stencil = ##f
                                              %! abjad.glissando(1)
                                            \override NoteColumn.glissando-skip = ##t
                                              %! abjad.glissando(1)
                                            \override NoteHead.no-ledgers = ##t
                                            c'''16
                                            [
                                              %! abjad.glissando(6)
                                            \revert Accidental.stencil
                                              %! abjad.glissando(6)
                                            \revert NoteColumn.glissando-skip
                                              %! abjad.glissando(6)
                                            \revert NoteHead.no-ledgers
                                              %! abjad.glissando(6)
                                            \undo \hide NoteHead
                                            a''8
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            a''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''16
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            a''16
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \set stemLeftBeamCount = 2
                                            \set stemRightBeamCount = 1
                                            c'''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                \set stemLeftBeamCount = 1
                                                \set stemRightBeamCount = 2
                                                b''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                b''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 3
                                            c'''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            b''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \set stemLeftBeamCount = 3
                                            \set stemRightBeamCount = 1
                                            b''32
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 4/5
                                            {
                                                \set stemLeftBeamCount = 1
                                                \set stemRightBeamCount = 3
                                                c'''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                b''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                b''32
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''32
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \times 2/3
                                            {
                                                b''16
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \set stemLeftBeamCount = 2
                                                \set stemRightBeamCount = 1
                                                b''16
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            \set stemLeftBeamCount = 1
                                            \set stemRightBeamCount = 2
                                            c'''16
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            a''16
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                c'''8
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                g''8
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''8
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                            }
                                            g''8.
                                            [
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            c'''8.
                                            ]
                                            - \abjad-zero-padding-glissando
                                            \glissando
                                            \times 2/3
                                            {
                                                \override Voice.NoteHead.no-ledgers = ##t
                                                a''8
                                                [
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                c'''8
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                \afterGrace
                                                a''8
                                                ]
                                                - \abjad-zero-padding-glissando
                                                \glissando
                                                {
                                                    \once \override Stem.stencil = ##f
                                                    \once \override Flag.stencil = ##f
                                                    \once \override NoteHead.no-ledgers = ##t
                                                    \once \override Accidental.stencil = ##f
                                                    \revert Dots.staff-position
                                                    \once \override NoteHead.transparent = ##t
                                                    c'''16
                                                    \stopTextSpan
                                                }
                                            }
                                        }
                                        \context Voice = "ricochet 1 upper voice"
                                        {
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \voiceOne
                                                \override Voice.TupletNumber.stencil = ##f
                                                \override Voice.TupletBracket.stencil = ##f
                                                \override Voice.Rest.transparent = ##t
                                                \override Voice.Accidental.stencil = ##f
                                                \override Voice.NoteHead.transparent = ##t
                                                \override Voice.NoteHead.no-ledgers = ##t
                                                \override Voice.Dots.stencil = ##f
                                                \override Voice.Flag.stencil = ##f
                                                \once \override Beam.grow-direction = #right
                                                c'''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                c'''64 * 21/16
                                                c'''64 * 13/16
                                                ]
                                            }
                                            s1 * 3/16
                                            s1 * 1/4
                                            s1 * 3/16
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/8
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            s1 * 1/16
                                            \times 2/3
                                            {
                                                s1 * 1/16
                                                s1 * 1/16
                                                s1 * 1/16
                                            }
                                            s1 * 1/32
                                            s1 * 1/32
                                            s1 * 1/32
                                            s1 * 1/32
                                            \times 4/5
                                            {
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                                s1 * 1/32
                                            }
                                            \times 2/3
                                            {
                                                s1 * 1/16
                                                s1 * 1/16
                                                s1 * 1/16
                                            }
                                            s1 * 1/16
                                            s1 * 1/16
                                            \times 2/3
                                            {
                                                s1 * 1/8
                                                s1 * 1/8
                                                s1 * 1/8
                                            }
                                            \tweak text #tuplet-number::calc-fraction-text
                                            \times 1/1
                                            {
                                                \my-hack-slash
                                                \once \override NoteHead.X-extent = #'(0 . 0)
                                                \once \override Beam.grow-direction = #right
                                                g''64 * 15/8
                                                ^ \markup { \fontsize #-1 { balz. } }
                                                [
                                                g''64 * 21/16
                                                g''64 * 13/16
                                                ]
                                                \revert Accidental.stencil
                                                \revert Staff.Clef.stencil
                                                \revert Glissando.bound-details.left.padding
                                                \revert Glissando.bound-details.right.padding
                                                \revert Staff.NoteHead.no-ledgers
                                                \revert Staff.StaffSymbol.line-positions
                                            }
                                            s1 * 1/8
                                            s1 * 3/16
                                            \times 2/3
                                            {
                                                s1 * 1/8
                                                s1 * 1/8
                                                s1 * 1/8
                                            }
                                        }
                                    >>
                                    \oneVoice
                                    \staff-line-count 5
                                    \clef "bass"
                                    <e, b,>4.
                                    \fff
                                    - \tweak padding #8
                                    - \abjad-dashed-line-with-hook
                                    - \tweak bound-details.left.text \markup \concat { \override #'(font-name . " Bodoni72 Book Italic ") \override #'(style . "box") \override #'(box-padding . 0.5) \whiteout \box \fontsize #0 { \column { \line { III + IV } \line { Senza vib. }  } } \hspace #0.5 }
                                    - \tweak bound-details.right.padding -2
                                    \startTextSpan
                                    ~
                                    \revert Staff.BarLine.bar-extent
                                    <e, b,>4.
                                    ~
                                    \afterGrace
                                    <e, b,>4.
                                    {
                                        \once \override Stem.stencil = ##f
                                        \once \override Flag.stencil = ##f
                                        \once \override NoteHead.no-ledgers = ##t
                                        \once \override Accidental.stencil = ##f
                                        \once \override NoteHead.transparent = ##t
                                        c'16
                                        _ \stop-on-string
                                        \stopTextSpan
                                    }
                                    c'4
                                    c'8
                                    c'8
                                    \times 4/5
                                    {
                                        c'8
                                        c'8
                                        c'16
                                    }
                                    \times 2/3
                                    {
                                        c'16
                                        c'16
                                        c'8
                                        c'8
                                    }
                                    c'4
                                    c'4.
                                    c'8
                                    c'4.
                                }
                            }
                        }
                    >>
                }
            >>
        }
    >>
  %! abjad.LilyPondFile._get_format_pieces()
}
