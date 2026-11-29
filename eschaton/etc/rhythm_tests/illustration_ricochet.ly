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
            \time 5/4
            s1 * 5/4
              %! +SCORE
            - \tweak padding #14
              %! +SCORE
            - \tweak transparent ##t
              %! +SCORE
            ^ \markup { S }
            \time 3/4
            s1 * 3/4
        }
        \context StaffGroup = "Staff Group"
        <<
            \context GrandStaff = "sub group 1"
            <<
                \context Staff = "altoflute staff"
                {
                    \context Voice = "altoflute voice"
                    {
                        <<
                            \context Voice = "ricochet 1 lower voice"
                            {
                                \tweak text #tuplet-number::calc-fraction-text
                                \times 5/4
                                {
                                    \voiceTwo
                                    \override Voice.TupletBracket.direction = #UP
                                    c'4
                                    c'4
                                    c'4
                                    c'4
                                }
                                c'8.
                                c'8.
                                c'8.
                                c'8.
                            }
                            \context Voice = "ricochet 1 upper voice"
                            {
                                \tweak text #tuplet-number::calc-fraction-text
                                \times 5/4
                                {
                                    \voiceOne
                                    \override Voice.TupletNumber.stencil = ##f
                                    \override Voice.TupletBracket.stencil = ##f
                                    \override Voice.Rest.transparent = ##t
                                    \override Voice.Accidental.stencil = ##f
                                    s1 * 1/4
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \my-hack-slash
                                        \once \override Beam.grow-direction = #right
                                        c'64 * 15/8
                                        ^ \markup { \fontsize #-1 { balz. } }
                                        [
                                        c'64 * 21/16
                                        c'64 * 13/16
                                        ]
                                    }
                                    s1 * 3/16
                                    s1 * 1/4
                                    \tweak text #tuplet-number::calc-fraction-text
                                    \times 1/1
                                    {
                                        \my-hack-slash
                                        \once \override Beam.grow-direction = #right
                                        c'64 * 15/8
                                        ^ \markup { \fontsize #-1 { balz. } }
                                        [
                                        c'64 * 21/16
                                        c'64 * 13/16
                                        ]
                                    }
                                    s1 * 3/16
                                }
                                s1 * 3/16
                                \tweak text #tuplet-number::calc-fraction-text
                                \times 1/1
                                {
                                    \my-hack-slash
                                    \once \override Beam.grow-direction = #right
                                    c'64 * 15/8
                                    ^ \markup { \fontsize #-1 { balz. } }
                                    [
                                    c'64 * 21/16
                                    c'64 * 13/16
                                    ]
                                }
                                s1 * 1/8
                                s1 * 3/16
                                \tweak text #tuplet-number::calc-fraction-text
                                \times 1/1
                                {
                                    \my-hack-slash
                                    \once \override Beam.grow-direction = #right
                                    c'64 * 15/8
                                    ^ \markup { \fontsize #-1 { balz. } }
                                    [
                                    c'64 * 21/16
                                    c'64 * 13/16
                                    ]
                                }
                                s1 * 1/8
                            }
                        >>
                        \oneVoice
                    }
                }
                \context Staff = "oboe staff"
                {
                    \context Voice = "oboe voice"
                    {
                        r2.
                        r2
                        r2.
                    }
                }
                \context Staff = "bassclarinet staff"
                {
                    \context Voice = "bassclarinet voice"
                    {
                        r2.
                        r2
                        r2.
                    }
                }
            >>
            \context GrandStaff = "sub group 2"
            <<
                \context Staff = "percussion 1 staff"
                {
                    \context Voice = "percussion 1 voice"
                    {
                        r2.
                        r2
                        r2.
                    }
                }
                \context Staff = "percussion 2 staff"
                {
                    \context Voice = "percussion 2 voice"
                    {
                        r2.
                        r2
                        r2.
                    }
                }
            >>
            \context Staff = "guitar staff"
            {
                \context Voice = "guitar voice"
                {
                    r2.
                    r2
                    r2.
                }
            }
            \context Staff = "harp staff"
            {
                \context Voice = "harp voice"
                {
                    r2.
                    r2
                    r2.
                }
            }
            \context GrandStaff = "sub group 3"
            <<
                \context Staff = "piano 1 staff"
                {
                    \context Voice = "piano 1 voice"
                    {
                        r2.
                        r2
                        r2.
                    }
                }
                \context Staff = "piano 2 staff"
                {
                    \context Voice = "piano 2 voice"
                    {
                        r2.
                        r2
                        r2.
                    }
                }
            >>
            \context GrandStaff = "sub group 4"
            <<
                \context Staff = "violin staff"
                {
                    \context Voice = "violin voice"
                    {
                        r2.
                        r2
                        r2.
                    }
                }
                \context Staff = "viola staff"
                {
                    \context Voice = "viola voice"
                    {
                        r2.
                        r2
                        r2.
                    }
                }
                \context Staff = "cello staff"
                {
                    \context Voice = "cello voice"
                    {
                        r2.
                        r2
                        r2.
                    }
                }
                \context Staff = "contrabass staff"
                {
                    \context Voice = "contrabass voice"
                    {
                        r2.
                        r2
                        r2.
                    }
                }
            >>
        >>
    >>
  %! abjad.LilyPondFile._get_format_pieces()
}
