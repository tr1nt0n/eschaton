import abjad
from abjadext import rmakers
import baca
import evans
import trinton
import itertools
from eschaton import library
from eschaton import rhythm
from eschaton import meter
from eschaton import pitch

# score

score = library.eschaton_score([(1, 8) for _ in range(35)])

# form annotations

# library.annotate_form(
#     voice=score["altoflute voice"], material=5, stage=2, measure_range=(1, 35)
# )
#
# library.annotate_form(
#     voice=score["altoflute voice"], material=4, stage=1, measure_range=(36, 106)
# )
#
# library.annotate_form(
#     voice=score["altoflute voice"], material=2, stage=3, measure_range=(107, 159)
# )
#
# library.annotate_form(
#     voice=score["altoflute voice"], material=3, stage=2, measure_range=(160, 212)
# )
#
# library.annotate_form(
#     voice=score["oboe voice"], material=5, stage=2, measure_range=(1, 71)
# )
#
# library.annotate_form(
#     voice=score["oboe voice"], material=1, stage=1, measure_range=(72, 106)
# )
#
# library.annotate_form(
#     voice=score["oboe voice"], material=2, stage=3, measure_range=(107, 195)
# )
#
# library.annotate_form(
#     voice=score["oboe voice"], material=5, stage=2, measure_range=(196, 212)
# )

# meter

# violin + oboe: start SO high while glissandi die down to background, get low and loud by the end
# glissandi: dying out for the first few measures with silences about a sixteenth note max after
# the violin + oboe's rests

# violin + oboe meter

# high + short and fluttery w/ occassional flashes to the low/loud of the ending

for voice_name in ["oboe voice", "violin voice"]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 3)),
        evans.RhythmHandler(meter.write_meter(index=0, attack_limit=3)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((3,)),
    )

    trinton.make_music(
        lambda _: trinton.select_target(_, (4, 8)),
        evans.RhythmHandler(meter.write_meter(index=0, attack_limit=2)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((5,)),
    )

    trinton.make_music(
        lambda _: trinton.select_target(_, (9, 12)),
        evans.RhythmHandler(meter.write_meter(index=1, attack_limit=3)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((4,)),
    )

    # begin elongating and lowering in pitch

    trinton.make_music(
        lambda _: trinton.select_target(_, (13, 30)),
        evans.RhythmHandler(meter.write_meter(index=2, attack_limit=3)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((2, 4, 5, 7)),
    )

    trinton.make_music(
        lambda _: trinton.select_target(_, (31, 35)),
        evans.RhythmHandler(meter.write_meter(index=0, attack_limit=1)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((5,)),
    )


# glissandi (strings CLT on side of bridge, vibraphone + crotales) follow oboe + violin until mm 13

for voice_name in [
    "viola voice",
    "cello voice",
    "contrabass voice",
    "percussion 1 voice",
    "percussion 2 voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 3)),
        evans.RhythmHandler(meter.write_meter(index=0, attack_limit=3)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((3,)),
    )

    trinton.make_music(
        lambda _: trinton.select_target(_, (4, 8)),
        evans.RhythmHandler(meter.write_meter(index=0, attack_limit=2)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((5,)),
    )

    trinton.make_music(
        lambda _: trinton.select_target(_, (9, 12)),
        evans.RhythmHandler(meter.write_meter(index=1, attack_limit=3)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((4,)),
    )

    trinton.make_music(
        lambda _: trinton.select_target(_, (13,)),
        evans.RhythmHandler(meter.write_meter(index=2, attack_limit=1)),
        voice=score[voice_name],
    )

for voice_name in [
    "bassclarinet voice",
    "viola voice",
    "cello voice",
    "contrabass voice",
    "percussion 1 voice",
    "percussion 2 voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (14, 18)),
        evans.RhythmHandler(meter.write_meter(index=0, attack_limit=1)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_preprocessor((100,)),
    )

    trinton.make_music(
        lambda _: trinton.select_target(_, (19, 24)),
        evans.RhythmHandler(meter.write_meter(index=0, attack_limit=1)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_preprocessor((100,)),
    )

    trinton.make_music(
        lambda _: trinton.select_target(_, (25, 35)),
        evans.RhythmHandler(meter.write_meter(index=0, attack_limit=1)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_preprocessor((100,)),
    )

# 1 from 14 until 18 (percussion CLT on muted key, viola + bass still CLT on side of bridge, cello double muted gliss + bass clarinet half air "unison" bend)
# 2 from 19 until 24 (percussion CLT on muted key, bass still CLT on side of bridge, viola + cello double muted gliss + bass clarinet half air "unison" bend)
# 3 from 25 until 35 (percussion CLT on muted key, viola + cello + bass double muted gliss + bass clarinet half air "unison" bend)

# rhythms

# glissandi rhythms

for voice_name in ["percussion 1 voice", "viola voice", "contrabass voice"]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 13)),
        rhythm.rhythm_1(
            stage=2,
            selector=trinton.logical_ties(pitched=True, grace=False),
            invert_rest=False,
        ),
        voice=score[voice_name],
    )

for voice_name in ["percussion 2 voice", "cello voice"]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 13)),
        rhythm.rhythm_1(
            stage=3,
            selector=trinton.logical_ties(pitched=True, grace=False),
            invert_rest=False,
        ),
        voice=score[voice_name],
    )

for voice_name in [
    "percussion 1 voice",
    "percussion 2 voice",
    "viola voice",
    "cello voice",
    "contrabass voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 13)),
        rhythm.turn_to_runs(selector=trinton.logical_ties(pitched=True, grace=False)),
        voice=score[voice_name],
    )

for voice_name in [
    "bassclarinet voice",
    "viola voice",
    "cello voice",
    "contrabass voice",
    "percussion 1 voice",
    "percussion 2 voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (14, 18)),
        rhythm.rhythm_1(
            stage=2,
            selector=trinton.logical_ties(pitched=True, grace=False),
            invert_rest=True,
        ),
        voice=score[voice_name],
    )

    trinton.make_music(
        lambda _: trinton.select_target(_, (19, 24)),
        rhythm.rhythm_1(
            stage=3,
            selector=trinton.logical_ties(pitched=True, grace=False),
            invert_rest=True,
        ),
        voice=score[voice_name],
    )

# oboe rhythms

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 13)),
    rhythm.rhythm_1(
        stage=2,
        selector=trinton.logical_ties(pitched=True, grace=False),
        invert_rest=False,
    ),
    voice=score["oboe voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (14, 15)),
    rhythm.rhythm_1(
        stage=1,
        selector=trinton.logical_ties(pitched=True, grace=False),
        invert_rest=False,
    ),
    voice=score["oboe voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (16, 22)),
    rhythm.rhythm_1(
        stage=2,
        selector=trinton.logical_ties(pitched=True, grace=False),
        invert_rest=False,
    ),
    voice=score["oboe voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (23, 35)),
    rhythm.rhythm_1(
        stage=3,
        selector=trinton.logical_ties(pitched=True, grace=False),
        invert_rest=False,
    ),
    voice=score["oboe voice"],
)

# violin rhythms

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 13)),
    rhythm.rhythm_1(
        stage=3,
        selector=trinton.logical_ties(pitched=True, grace=False),
        invert_rest=False,
    ),
    voice=score["violin voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (14, 18)),
    rhythm.rhythm_1(
        stage=1,
        selector=trinton.logical_ties(pitched=True, grace=False),
        invert_rest=False,
    ),
    voice=score["violin voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (19, 25)),
    rhythm.rhythm_1(
        stage=2,
        selector=trinton.logical_ties(pitched=True, grace=False),
        invert_rest=False,
    ),
    voice=score["violin voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (26, 35)),
    rhythm.rhythm_1(
        stage=3,
        selector=trinton.logical_ties(pitched=True, grace=False),
        invert_rest=False,
    ),
    voice=score["violin voice"],
)


# rewrite time signatures

trinton.change_time_signatures(
    score=score,
    global_context="Global Context",
    measure_range=(1, 35),
    replacement_signatures=[
        (3, 8),
        (5, 16),
        (5, 16),
        (6, 16),
        (2, 8),
        (5, 8),
        (7, 8),
        (5, 16),
        (5, 16),
        (5, 8),
    ],
)

for voice_name in [
    "altoflute voice",
    "oboe voice",
    "bassclarinet voice",
    "percussion 1 voice",
    "percussion 2 voice",
    "guitar voice",
    "harp voice",
    "piano 1 voice",
    "piano 2 voice",
    "violin voice",
    "viola voice",
    "cello voice",
    "contrabass voice",
]:

    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 10)),
        trinton.rewrite_meter_command(boundary_depth=-1),
        voice=score[voice_name],
    )

# pitching and attachments

# oboe pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 3)),
    evans.PitchHandler(["ef'''"]),
    voice=score["oboe voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (4, 10)),
    evans.PitchHandler(
        pitch.return_material_5_pitches(index=2, guitar=False, harp=False)
    ),
    trinton.transpose_command(semitones=27),
    trinton.octavation(
        octave=-1,
        selector=trinton.select_logical_ties_by_index(
            [
                1,
                3,
                5,
                6,
                7,
                8,
                9,
                10,
                11,
            ],
            pitched=True,
            grace=False,
        ),
    ),
    trinton.octavation(
        octave=-2,
        selector=trinton.select_logical_ties_by_index([12], pitched=True, grace=False),
    ),
    trinton.octavation(
        octave=-3,
        selector=trinton.select_logical_ties_by_index(
            [13, 14, 15], pitched=True, grace=False
        ),
    ),
    # trinton.annotate_leaves_locally(
    #     selector=trinton.logical_ties(first=True, pitched=True, grace=False)
    # ),
    voice=score["oboe voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 10)),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True, grace=False)
    #     selector=trinton.leaves(grace=False)
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [
                0,
                1,
                2,
                3,
                4,
                5,
                10,
                11,
                12,
                13,
                14,
                15,
                16,
                17,
                18,
                25,
                26,
                28,
                31,
                34,
                35,
                39,
                40,
                41,
                42,
                43,
            ],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=2),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index([21, 22, 23, 24]),
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.Dynamic("p"), abjad.StartHairpin("<"), abjad.Dynamic("f")],
        selector=trinton.select_logical_ties_by_index(
            [0, -5, -1], first=True, pitched=True, grace=False
        ),
    ),
    voice=score["oboe voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 5)),
    library.vibrato_spanner(
        selector=trinton.logical_ties(pitched=True, grace=False),
        index=6,
        peak_multiplier=2,
        hspace=-2.2,
    ),
    voice=score["oboe voice"],
)

# trinton.make_music(
#     lambda _: trinton.select_target(_, (5,)),
#     library.vibrato_spanner(
#         selector=trinton.logical_ties(pitched=True, grace=False),
#         index=5,
#         peak_multiplier=1,
#         hspace=-2.2,
#     ),
#     voice=score["oboe voice"],
# )

trinton.make_music(
    lambda _: trinton.select_target(_, (6,)),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [
                abjad.LilyPondLiteral(r"\slapped", site="before"),
                abjad.LilyPondLiteral(r"\revert-noteheads", site="absolute_after"),
            ]
        ),
        selector=trinton.select_leaves_by_index([0, -1], pitched=True),
    ),
    trinton.attachment_command(
        attachments=[abjad.LaissezVibrer()],
        selector=trinton.select_logical_ties_by_index(
            [3, 4], last=True, pitched=True, grace=False
        ),
    ),
    library.vibrato_spanner(
        selector=trinton.logical_ties(exclude=[0, 1, 2], pitched=True, grace=False),
        index=6,
        peak_multiplier=2,
        hspace=-2.2,
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="Slap",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=12.5,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True, grace=False
        ),
        right_padding=4,
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="+ sustain pitch",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=14.5,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [3, -1], pitched=True, first=True, grace=False
        ),
        command="One",
        right_padding=4,
    ),
    voice=score["oboe voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (7,)),
    library.vibrato_spanner(
        selector=trinton.logical_ties(pitched=True, grace=False),
        index=9,
        peak_multiplier=2,
        hspace=-2.2,
    ),
    voice=score["oboe voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (8, 9)),
    library.vibrato_spanner(
        selector=trinton.logical_ties(pitched=True, grace=False),
        index=3,
        peak_multiplier=7,
        hspace=-2.2,
    ),
    voice=score["oboe voice"],
)

# bass clarinet pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (6, 10)),
    trinton.aftergrace_command(
        slash=True, selector=trinton.logical_ties(pitched=True, grace=False)
    ),
    evans.PitchHandler(["f", "df"]),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_logical_ties_by_index(
            [0, 1, 2, 3, 4, 5], first=True, pitched=True
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.LilyPondLiteral(r"\half-air", site="before")],
        selector=trinton.pleaves(),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="1/2 air",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=6,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([0, -1], pitched=True),
        right_padding=2,
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic("p")],
        selector=trinton.select_leaves_by_index([0], pitched=True, grace=False),
    ),
    voice=score["bassclarinet voice"],
)

# percussion pitching

for voice_name, markup_pitch, raise_number in zip(
    ["percussion 1 voice", "percussion 2 voice"],
    ["ef'", "ef'''"],
    [-3.75, 3.5],
):
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 10)),
        library.bow_contact_staff(
            selector=trinton.select_logical_ties_by_index([0], first=True, grace=False),
            reset=False,
        ),
        trinton.aftergrace_command(
            slash=True,
            selector=trinton.select_logical_ties_by_index(
                [-3, -2, -1], first=True, pitched=True, grace=False
            ),
        ),
        trinton.pitch_with_selector_command(
            pitch_list=["c'''", "c'"],
            selector=trinton.logical_ties(pitched=True),
        ),
        library.multiple_muting(
            selector=trinton.select_logical_ties_by_index(
                [-6, -5, -4, -3, -2, -1], pitched=True
            )
        ),
        trinton.linear_attachment_command(
            attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
            selector=trinton.select_logical_ties_by_index(
                [-6, -5, -4, -3, -2, -1], first=True, pitched=True
            ),
        ),
        trinton.change_notehead_command(notehead="cross", selector=trinton.pleaves()),
        # trinton.annotate_leaves_locally(selector=trinton.logical_ties(first=True, pitched=True)),
        trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
        trinton.hooked_spanner_command(
            string=trinton.boxed_markup(
                string=r"w/ bow, CLT",
                column="\center-column",
                font_name="Bodoni72 Book Italic",
                fontsize=0,
                string_only=True,
            ),
            full_string=True,
            padding=7,
            style="dashed-line-with-hook",
            selector=trinton.select_logical_ties_by_index(
                [0, -1], first=True, pitched=True
            ),
            right_padding=1,
        ),
        trinton.linear_attachment_command(
            attachments=[abjad.Dynamic('"p"')],
            selector=trinton.select_logical_ties_by_index(
                [0], first=True, pitched=True
            ),
        ),
        trinton.attachment_command(
            attachments=[
                abjad.Markup(
                    rf"""\markup {{
                        \score {{
                            \new Staff \with {{
                              \remove "Time_signature_engraver"
                            }}
                            {{
                                \clef "treble"
                                \override Staff.Stem.stencil = ##f
                                \override Staff.Flag.stencil = ##f
                                \override Staff.Dots.stencil = ##f
                                {markup_pitch}64
                            }}
                            \layout {{
                              ragged-right = ##t
                              indent = 0\cm
                            }}
                          }}
                        \fontsize #10
                        \override #'(font-name . "ekmelos")
                        \raise #{raise_number}
                        {{
                            \char ##xeb72
                        }}
                    }}"""
                )
            ],
            selector=trinton.select_leaves_by_index([0]),
            direction=abjad.DOWN,
        ),
        voice=score[voice_name],
        beam_meter=True,
    )

# guitar pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (6,)),
    evans.RhythmHandler(evans.tuplet([(-1, 1, -1, 1, -1), (-1, 1, -1, 1), (-1,)])),
    rmakers.rewrite_dots,
    trinton.treat_tuplets(),
    trinton.respell_tuplets_command(rewrite_brackets=False),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["guitar voice"],
    preprocessor=trinton.fuse_sixteenths_preprocessor((2, 3, 100)),
)

trinton.make_music(
    lambda _: trinton.select_target(_, (7,)),
    evans.RhythmHandler(evans.tuplet([(-1,), (-1, 1, -1, 1), (-1,)])),
    rmakers.rewrite_dots,
    trinton.treat_tuplets(),
    trinton.respell_tuplets_command(rewrite_brackets=False),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["guitar voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((4, 2, 1)),
)

trinton.make_music(
    lambda _: trinton.select_target(_, (9, 10)),
    evans.RhythmHandler(evans.talea([100], 16)),
    # make this gliss down also
    trinton.rewrite_meter_command(boundary_depth=-1),
    trinton.aftergrace_command(
        slash=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.tremolo_command(selector=trinton.pleaves()),
    voice=score["guitar voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (6, 10)),
    evans.PitchHandler(
        [
            ["ef'''", "b''", "a''", "ef''"],
            ["ef'''", "b''", "a''", "ef''"],
            ["e''", "b'", "g'", "d'"],
            ["ef'''", "b''", "a''", "ef''"],
            ["ef'''", "b''", "a''", "ef''"],
            ["ef'''", "b''", "a''", "ef''"],
            ["ef'''", "b''", "a''", "ef''"],
            ["e''", "b'", "g'", "d'"],
        ]
    ),
    trinton.change_notehead_command(
        notehead="harmonic",
        selector=trinton.logical_ties(pitched=True, exclude=[2, -1]),
    ),
    trinton.continuous_glissando(
        zero_padding=True,
        selector=trinton.select_logical_ties_by_index([-2, -1], pitched=True),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [
                0,
                10,
                13,
                15,
                16,
                18,
            ],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=4),
        ],
        selector=trinton.select_leaves_by_index([4, 5, 7, 8], grace=False),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [abjad.StartSlur(), abjad.StopSlur()],
        ),
        selector=trinton.select_logical_ties_by_index(
            [-2, -1], first=True, pitched=True
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation(">")],
        selector=trinton.logical_ties(
            exclude=[-1], first=True, pitched=True, grace=False
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation("open")],
        selector=trinton.select_logical_ties_by_index(
            [2, -1], first=True, pitched=True
        ),
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.leaves(grace=False),
    #     selector=trinton.logical_ties(first=True, pitched=True),
    #     direction=abjad.DOWN
    # ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"Rasg.",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=9.5,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [-2, -1], first=True, pitched=True
        ),
        right_padding=2,
        command="Two",
    ),
    trinton.spanner_command(
        strings=[
            trinton.boxed_markup(
                string=r"MST",
                column="\center-column",
                font_name="Bodoni72 Book Italic",
                fontsize=0,
                string_only=True,
            ),
            trinton.boxed_markup(
                string=r"MSP",
                column="\center-column",
                font_name="Bodoni72 Book Italic",
                fontsize=0,
                string_only=True,
            ),
        ],
        selector=trinton.select_logical_ties_by_index(
            [-2, -1], first=True, pitched=True
        ),
        style="solid-line-with-arrow",
        padding=12.5,
        right_padding=0,
        direction=None,
        full_string=True,
        end_hook=False,
        end_hook_right_padding=0,
        command="One",
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic("pp")],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    voice=score["guitar voice"],
)

# harp pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (6,)),
    evans.RhythmHandler(
        evans.tuplet([(-1, 1, -1, 1, -1, 1), (-1, 1, -1, 1, -1), (-1,)])
    ),
    rmakers.rewrite_dots,
    trinton.treat_tuplets(),
    trinton.respell_tuplets_command(rewrite_brackets=False),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["harp voice"],
    preprocessor=trinton.fuse_sixteenths_preprocessor((2, 3, 100)),
)

trinton.make_music(
    lambda _: trinton.select_target(_, (7,)),
    evans.RhythmHandler(evans.tuplet([(-1,), (-1, 1, -2, 1, -2), (-1,)])),
    rmakers.rewrite_dots,
    trinton.treat_tuplets(),
    trinton.respell_tuplets_command(rewrite_brackets=False),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["harp voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((4, 2, 1)),
)

trinton.make_music(
    lambda _: trinton.select_target(_, (9, 10)),
    evans.RhythmHandler(evans.talea([100], 16)),
    # make this gliss down also
    trinton.rewrite_meter_command(boundary_depth=-1),
    trinton.aftergrace_command(
        slash=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.tremolo_command(selector=trinton.pleaves()),
    voice=score["harp voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (6, 10)),
    evans.PitchHandler([["a'''", "b'''", "ef''''"]]),
    trinton.change_notehead_command(
        notehead="cross", selector=trinton.logical_ties(pitched=True, exclude=[2, -1])
    ),
    trinton.continuous_glissando(
        zero_padding=True,
        selector=trinton.select_logical_ties_by_index([-2, -1], pitched=True),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [
                0,
                11,
                14,
                18,
            ],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
        ],
        selector=trinton.select_leaves_by_index([5, 6, 10], grace=False),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [abjad.StartSlur(), abjad.StopSlur()],
        ),
        selector=trinton.select_logical_ties_by_index(
            [-2, -1], first=True, pitched=True
        ),
        direction=abjad.DOWN,
    ),
    trinton.attachment_command(
        attachments=[
            abjad.Clef("treble"),
            abjad.LilyPondLiteral(
                [
                    r"\once \override Staff.Clef.X-extent = ##f",
                    r"\once \override Staff.Clef.extra-offset = #'(-3 . 0)",
                ],
                site="before",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation(">")],
        selector=trinton.logical_ties(
            exclude=[-1], first=True, pitched=True, grace=False
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation("stopped")],
        selector=trinton.logical_ties(exclude=[2, -1], first=True, pitched=True),
    ),
    # trinton.annotate_leaves_locally(
    #     selector=trinton.leaves(grace=False),
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     direction=abjad.DOWN
    # ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"Bisbig.",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13.5,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [-2, -1], first=True, pitched=True
        ),
        right_padding=2,
        command="Two",
    ),
    trinton.spanner_command(
        strings=[
            trinton.boxed_markup(
                string=r"Near the soundboard",
                column="\center-column",
                font_name="Bodoni72 Book Italic",
                fontsize=0,
                string_only=True,
            ),
            trinton.boxed_markup(
                string=r"Near the neck",
                column="\center-column",
                font_name="Bodoni72 Book Italic",
                fontsize=0,
                string_only=True,
            ),
        ],
        selector=trinton.select_logical_ties_by_index(
            [-2, -1], first=True, pitched=True
        ),
        style="solid-line-with-arrow",
        padding=16.5,
        right_padding=0,
        direction=None,
        full_string=True,
        end_hook=False,
        end_hook_right_padding=0,
        command="One",
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic("pp")],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    trinton.ottava_command(
        octave=1, selector=trinton.select_leaves_by_index([0, -1], pitched=True)
    ),
    voice=score["harp voice"],
)

# piano pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (6,)),
    evans.RhythmHandler(evans.tuplet([(-1, 1, -2, 1, -2), (-1, 1, -2, 1, -2), (-1,)])),
    rmakers.rewrite_dots,
    trinton.treat_tuplets(),
    trinton.respell_tuplets_command(rewrite_brackets=False),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["piano 1 voice"],
    preprocessor=trinton.fuse_sixteenths_preprocessor((2, 3, 100)),
)

trinton.make_music(
    lambda _: trinton.select_target(_, (7,)),
    evans.RhythmHandler(evans.tuplet([(-1,), (-1, 1, -1, 1, -1), (-1,)])),
    rmakers.rewrite_dots,
    trinton.treat_tuplets(),
    trinton.respell_tuplets_command(rewrite_brackets=False),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["piano 1 voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((4, 2, 1)),
)

trinton.make_music(
    lambda _: trinton.select_target(_, (9, 10)),
    evans.RhythmHandler(evans.talea([100], 16)),
    # make this gliss down also
    trinton.rewrite_meter_command(boundary_depth=-1),
    trinton.aftergrace_command(
        slash=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.tremolo_command(selector=trinton.pleaves()),
    voice=score["piano 1 voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (6, 10)),
    evans.PitchHandler(
        [
            ["c'''''", "b''''", "as''''"],
            ["c'''''", "b''''", "as''''"],
            ["c'''''", "b''''", "as''''"],
            ["c'''''", "b''''", "as''''"],
            ["c'''''", "b''''", "as''''"],
            ["c'''''", "b''''", "as''''"],
            ["c'''''", "b''''", "as''''"],
            ["b''", "bf''", "a''"],
        ]
    ),
    trinton.force_accidentals_command(
        selector=trinton.select_logical_ties_by_index(
            [-1], pitched=True, grace=True, first=True
        )
    ),
    trinton.change_notehead_command(
        notehead="cross", selector=trinton.logical_ties(pitched=True, exclude=[2, -1])
    ),
    trinton.continuous_glissando(
        zero_padding=True,
        selector=trinton.select_logical_ties_by_index([-2, -1], pitched=True),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index([0, 10, 13, 17], grace=False),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=2, right=1),
        ],
        selector=trinton.select_leaves_by_index([4, 5, 9], grace=False),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [abjad.StartSlur(), abjad.StopSlur()],
        ),
        selector=trinton.select_logical_ties_by_index(
            [-2, -1], first=True, pitched=True
        ),
        direction=abjad.DOWN,
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation(">")],
        selector=trinton.logical_ties(
            exclude=[-1], first=True, pitched=True, grace=False
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation("stopped")],
        selector=trinton.logical_ties(exclude=[2, -1], first=True, pitched=True),
    ),
    # trinton.annotate_leaves_locally(
    #     selector=trinton.leaves(grace=False),
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     direction=abjad.DOWN
    # ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic("pp")],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    trinton.attachment_command(
        attachments=[abjad.Arpeggio()],
        selector=trinton.select_logical_ties_by_index(
            [-2, -1], first=True, pitched=True
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.StartPianoPedal(), abjad.StopPianoPedal()],
        selector=trinton.select_logical_ties_by_index(
            [-2, -1], first=True, pitched=True
        ),
    ),
    trinton.ottava_command(
        octave=2, selector=trinton.select_leaves_by_index([0, -1], pitched=True)
    ),
    voice=score["piano 1 voice"],
)

# violin pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 3)),
    evans.PitchHandler(["ef'''"]),
    voice=score["violin voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (4, 10)),
    evans.PitchHandler(
        pitch.return_material_5_pitches(index=0, guitar=False, harp=False)
    ),
    trinton.transpose_command(semitones=27),
    trinton.octavation(
        octave=-1,
        selector=trinton.select_logical_ties_by_index(
            [1, 3, 5, 7, 8], pitched=True, grace=False
        ),
    ),
    trinton.octavation(
        octave=-2,
        selector=trinton.select_logical_ties_by_index(
            [9, 10, 11, 12, 13], pitched=True, grace=False
        ),
    ),
    trinton.octavation(
        octave=-3,
        selector=trinton.select_logical_ties_by_index(
            [14, 15], pitched=True, grace=False
        ),
    ),
    voice=score["violin voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 10)),
    # trinton.annotate_leaves_locally(
    #     selector=trinton.logical_ties(first=True, pitched=True, grace=False)
    #     # selector=trinton.leaves(grace=False)
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [
                0,
                1,
                2,
                3,
                4,
                5,
                6,
                7,
                8,
                9,
                10,
                11,
                12,
                13,
                14,
                15,
                16,
                17,
                18,
                25,
                26,
                29,
                32,
                36,
                39,
                40,
                41,
                42,
            ],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=2),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
        ],
        selector=trinton.select_leaves_by_index([21, 22, 23, 24, 27, 28]),
    ),
    trinton.change_notehead_command(
        notehead="half-harmonic",
        selector=trinton.select_logical_ties_by_index(
            [9, 10, 11, 12, 13], pitched=True, grace=False
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation(">")],
        selector=trinton.select_logical_ties_by_index(
            [9, 10, 11, 12, 13], first=True, pitched=True, grace=False
        ),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"Pizz.",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=9,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [9, 13], first=True, pitched=True, grace=False
        ),
        right_padding=4.5,
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.Dynamic("p"),
            abjad.StartHairpin("<"),
            abjad.Dynamic("f"),
            abjad.Articulation("open"),
        ],
        selector=trinton.select_logical_ties_by_index(
            [0, 16, -1, -1], first=True, pitched=True, grace=False
        ),
    ),
    voice=score["violin voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 4)),
    library.vibrato_spanner(
        selector=trinton.logical_ties(pitched=True, grace=False),
        index=3,
        peak_multiplier=2,
        hspace=-2.2,
    ),
    voice=score["violin voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (5,)),
    library.vibrato_spanner(
        selector=trinton.logical_ties(pitched=True, grace=False),
        index=3,
        peak_multiplier=1,
        hspace=-2.2,
    ),
    voice=score["violin voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (7, 8)),
    library.vibrato_spanner(
        selector=trinton.logical_ties(pitched=True, grace=False),
        index=7,
        peak_multiplier=3,
        hspace=-2.2,
    ),
    voice=score["violin voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (9,)),
    library.vibrato_spanner(
        selector=trinton.logical_ties(pitched=True, grace=False),
        index=0,
        peak_multiplier=7,
        hspace=-2.2,
    ),
    voice=score["violin voice"],
)

# viola pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 10)),
    library.bow_contact_staff(
        selector=trinton.select_logical_ties_by_index(
            [0, -6, -5], first=True, grace=False
        )
    ),
    trinton.attachment_command(
        attachments=[
            abjad.Clef("alto"),
            abjad.LilyPondLiteral(
                [
                    r"\once \override Staff.Clef.X-extent = ##f",
                    r"\once \override Staff.Clef.extra-offset = #'(0.5 . 0)",
                ],
                site="before",
            ),
        ],
        selector=trinton.select_logical_ties_by_index(
            [-3], first=True, pitched=True, grace=False
        ),
    ),
    trinton.aftergrace_command(
        slash=True,
        selector=trinton.select_logical_ties_by_index(
            [-3, -2, -1], first=True, pitched=True, grace=False
        ),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''", "c'"],
        selector=trinton.logical_ties(exclude=[-6, -5, -4, -3, -2, -1], pitched=True),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=[["bf''", "cqs'''"], ["cqs", "cs"]],
        selector=trinton.select_logical_ties_by_index(
            [-6, -5, -4, -3, -2, -1], pitched=True
        )
        # selector=trinton.logical_ties(pitched=True)
    ),
    library.multiple_muting(
        selector=trinton.select_logical_ties_by_index(
            [-6, -5, -4, -3, -2, -1], pitched=True
        )
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_logical_ties_by_index(
            [-6, -5, -4, -3, -2, -1], first=True, pitched=True
        ),
    ),
    # trinton.annotate_leaves_locally(selector=trinton.logical_ties(first=True, pitched=True)),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"CLT on the side of the bridge",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=6.5,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index([0, -6], first=True, grace=False),
        right_padding=2,
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"IV, MSP",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=10.25,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [-6, -1], first=True, pitched=True
        ),
        right_padding=1,
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.Dynamic('"mf"'), abjad.Dynamic("p")],
        selector=trinton.select_logical_ties_by_index(
            [0, -6], first=True, pitched=True
        ),
    ),
    voice=score["viola voice"],
    beam_meter=True,
)

# cello pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 10)),
    library.bow_contact_staff(
        selector=trinton.select_logical_ties_by_index(
            [0, -6, -5], first=True, grace=False
        )
    ),
    trinton.attachment_command(
        attachments=[
            abjad.Clef("bass"),
            abjad.LilyPondLiteral(
                [
                    r"\once \override Staff.Clef.X-extent = ##f",
                    r"\once \override Staff.Clef.extra-offset = #'(0.5 . 0)",
                ],
                site="before",
            ),
        ],
        selector=trinton.select_logical_ties_by_index(
            [-3], first=True, pitched=True, grace=False
        ),
    ),
    trinton.aftergrace_command(
        slash=True,
        selector=trinton.select_logical_ties_by_index(
            [-3, -2, -1], first=True, pitched=True, grace=False
        ),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''", "c'"],
        selector=trinton.logical_ties(exclude=[-6, -5, -4, -3, -2, -1], pitched=True),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=[["bf'", "cqs''"], ["cqs,", "cs,"]],
        selector=trinton.select_logical_ties_by_index(
            [-6, -5, -4, -3, -2, -1], pitched=True
        )
        # selector=trinton.logical_ties(pitched=True)
    ),
    library.multiple_muting(
        selector=trinton.select_logical_ties_by_index(
            [-6, -5, -4, -3, -2, -1], pitched=True
        )
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_logical_ties_by_index(
            [-6, -5, -4, -3, -2, -1], first=True, pitched=True
        ),
    ),
    # trinton.annotate_leaves_locally(selector=trinton.logical_ties(first=True, pitched=True)),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"CLT on the side of the bridge",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=6.5,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index([0, -6], first=True, grace=False),
        right_padding=2,
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"IV, MSP",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=9.5,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [-6, -1], first=True, pitched=True
        ),
        right_padding=1,
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.Dynamic('"mf"'), abjad.Dynamic("p")],
        selector=trinton.select_logical_ties_by_index(
            [0, -6], first=True, pitched=True
        ),
    ),
    voice=score["cello voice"],
    beam_meter=True,
)

# contrabass pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 10)),
    library.bow_contact_staff(
        selector=trinton.select_logical_ties_by_index(
            [0, -2, -1], first=True, grace=False
        )
    ),
    trinton.attachment_command(
        attachments=[abjad.Clef("bass")],
        selector=trinton.select_logical_ties_by_index(
            [-1], first=True, pitched=True, grace=False
        ),
    ),
    trinton.aftergrace_command(
        slash=True,
        selector=trinton.select_logical_ties_by_index(
            [-3, -2, -1], first=True, pitched=True, grace=False
        ),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''", "c'"],
        selector=trinton.logical_ties(exclude=[-2, -1], pitched=True),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=[["d'", "eqs'"], ["eqs,", "f,"]],
        selector=trinton.select_logical_ties_by_index([-2, -1], pitched=True)
        # selector=trinton.logical_ties(pitched=True)
    ),
    library.multiple_muting(
        selector=trinton.select_logical_ties_by_index([-2, -1], pitched=True)
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_logical_ties_by_index(
            [-2, -1], first=True, pitched=True
        ),
    ),
    # trinton.annotate_leaves_locally(selector=trinton.logical_ties(first=True, pitched=True)),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"CLT on the side of the bridge",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=6.5,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index([0, -2], first=True, grace=False),
        right_padding=-2,
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"IV, MSP",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=8,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [-2, -1], first=True, pitched=True
        ),
        right_padding=1,
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.Dynamic('"mf"'), abjad.Dynamic("p")],
        selector=trinton.select_logical_ties_by_index(
            [0, -2], first=True, pitched=True
        ),
    ),
    voice=score["contrabass voice"],
    beam_meter=True,
)

# globals

# title

# trinton.make_music(
#     lambda _: trinton.select_target(_, (1,)),
#     trinton.attachment_command(
#         attachments=[
#             abjad.bundle(
#                 trinton.boxed_markup(
#                     string=r"III. wait.",
#                     column="\center-column",
#                     font_name="Bodoni72 Book",
#                     fontsize=5,
#                     string_only=False,
#                 ),
#                 abjad.Tweak(r"- \tweak padding 17"),
#             ),
#         ],
#         selector=trinton.select_leaves_by_index([0]),
#         direction=abjad.UP,
#     ),
#     voice=score["Global Context"],
# )


# instrument names

library.write_instrument_names(score=score)
library.write_short_instrument_names(score=score)

# fermate

# trinton.fermata_measures(
#     score=score,
#     measures=[7],
#     fermata="middle-fermata",
#     voice_names=[
#         "altoflute voice",
#         "oboe voice",
#         "baritonesaxophone voice",
#         "bassclarinet voice",
#         "percussion 1 voice",
#         "percussion 2 voice",
#         "guitar voice",
#         "harp voice",
#         "piano 1 voice",
#         "piano 2 voice",
#         "violin voice",
#         "viola voice",
#         "cello voice",
#         "contrabass voice",
#     ],
#     font_size=14,
#     clef_whitespace=True,
#     blank=True,
#     last_measure=False,
#     padding=-8,
#     # extra_offset=2.5,
#     tag=abjad.Tag("+SCORE"),
# )

# tempi
#
# trinton.make_music(
#     lambda _: trinton.select_target(_, (1,)),
#     trinton.attachment_command(
#         attachments=[
#             trinton.tempo_markup(
#                 note_value=16,
#                 tempo=120,
#                 padding=10.5,
#                 note_head_fontsize=0.5,
#                 stem_length=1.5,
#                 text_fontsize=5.5,
#                 dotted=False,
#                 fraction=None,
#                 tempo_change=None,
#                 site="after",
#                 hspace=2,
#                 string_only=False,
#             ),
#         ],
#         selector=trinton.select_leaves_by_index([0]),
#         direction=abjad.UP,
#     ),
#     voice=score["Global Context"],
# )

# trinton.make_music(
#     lambda _: trinton.select_target(_, (3, 4)),
#     trinton.spanner_command(
#         strings=[
#             trinton.tempo_markup(
#                 note_value=8,
#                 tempo=112,
#                 padding=0,
#                 note_head_fontsize=0.5,
#                 stem_length=2,
#                 text_fontsize=8,
#                 dotted=False,
#                 fraction=None,
#                 tempo_change="accel.",
#                 site="after",
#                 hspace=0,
#                 string_only=True,
#             ),
#             trinton.tempo_markup(
#                 note_value=8,
#                 tempo=112,
#                 padding=0,
#                 note_head_fontsize=0.5,
#                 stem_length=2,
#                 text_fontsize=8,
#                 dotted=False,
#                 fraction=None,
#                 tempo_change=None,
#                 site="after",
#                 hspace=0,
#                 string_only=True,
#             ),
#         ],
#         selector=trinton.select_leaves_by_index([0, -1]),
#         style="solid-line-with-arrow",
#         padding=13,
#         tweaks=None,
#         right_padding=2,
#         direction=None,
#         full_string=True,
#         command="Three",
#     ),
#     voice=score["Global Context"],
# )

# barlines

# trinton.make_music(
#     lambda _: trinton.select_target(_, (7,)),
#     trinton.attachment_command(
#         attachments=[abjad.BarLine("||", site="after")],
#         selector=trinton.select_leaves_by_index([0]),
#     ),
#     voice=score["Global Context"],
# )

# trinton.make_music(
#     lambda _: trinton.select_target(_, (6,)),
#     trinton.attachment_command(
#         attachments=[
#             abjad.LilyPondLiteral(
#                 r"\once \override Score.BarLine.transparent = ##f", site="after"
#             ),
#             abjad.LilyPondLiteral(
#                 r"""\once \override Score.BarLine.glyph-name = ".|:" """,
#                 site="absolute_after",
#             ),
#         ],
#         selector=trinton.select_leaves_by_index([-1]),
#     ),
#     voice=score["Global Context"],
# )


# trinton.make_music(
#     lambda _: trinton.select_target(_, (7, 9)),
#     trinton.linear_attachment_command(
#         attachments=[
#             abjad.BarLine(".|:", site="before"),
#             abjad.BarLine(":|.", site="after"),
#         ],
#         selector=trinton.select_leaves_by_index([0, -1]),
#     ),
#     trinton.linear_attachment_command(
#         attachments=[
#             abjad.LilyPondLiteral(
#                 r'\tweak text " ×5 " \startMeasureSpanner', site="absolute_before"
#             ),
#             abjad.LilyPondLiteral(r"\stopMeasureSpanner", site="absolute_after"),
#         ],
#         selector=trinton.select_leaves_by_index([0, -1]),
#         direction=abjad.UP,
#     ),
#     voice=score["Global Context"],
# )


# beautification

trinton.remove_redundant_time_signatures(score=score)

# breaking

for measure in [1, 2, 4, 5, 8, 9]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (measure,)),
        trinton.attachment_command(
            attachments=[abjad.LilyPondLiteral(r"\noBreak", site="absolute_after")],
            selector=trinton.select_leaves_by_index([0]),
        ),
        voice=score["Global Context"],
    )

for measure in [
    3,
    6,
    7,
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (measure,)),
        trinton.attachment_command(
            attachments=[abjad.LilyPondLiteral(r"\break", site="absolute_after")],
            selector=trinton.select_leaves_by_index([0]),
        ),
        voice=score["Global Context"],
    )

# for measure in [4]:
#     trinton.make_music(
#         lambda _: trinton.select_target(_, (measure,)),
#         trinton.attachment_command(
#             attachments=[abjad.LilyPondLiteral(r"\noPageBreak", site="absolute_after")],
#             selector=trinton.select_leaves_by_index([0]),
#         ),
#         voice=score["Global Context"],
#     )
#
for measure in [10]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (measure,)),
        trinton.attachment_command(
            attachments=[abjad.LilyPondLiteral(r"\pageBreak", site="absolute_after")],
            selector=trinton.select_leaves_by_index([0]),
        ),
        voice=score["Global Context"],
    )

# spacing

trinton.make_music(
    lambda _: trinton.select_target(_, (1,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (6 23 35 40 22 30 30)))",
                site="absolute_before",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1,)),
    trinton.attachment_command(
        attachments=[
            abjad.bundle(
                abjad.Markup(r"\markup { S }"),
                r"- \tweak transparent ##t",
                r"- \tweak padding #17",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
        direction=abjad.UP,
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (4,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (6 15 21 24 20 26 20 23 20 24 23)))",
                site="absolute_before",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (7,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (0 18 21 21 19 19 17 22 23 23 22)))",
                site="absolute_before",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (8,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (0 17 21 20 24 27 16 23 24 22 21)))",
                site="absolute_before",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
    ),
    voice=score["Global Context"],
)

# trinton.make_music(
#     lambda _: trinton.select_target(_, (7,)),
#     trinton.attachment_command(
#         attachments=[
#             abjad.bundle(
#                 abjad.Markup(r"\markup { S }"),
#                 r"- \tweak transparent ##t",
#                 r"- \tweak padding #18",
#             ),
#         ],
#         selector=trinton.select_leaves_by_index([0]),
#         tag=abjad.Tag("+SCORE"),
#         direction=abjad.UP,
#     ),
#     voice=score["Global Context"],
# )

# trinton.make_music(
#     lambda _: trinton.select_target(_, (11,)),
#     trinton.attachment_command(
#         attachments=[
#             abjad.LilyPondLiteral(
#                 r"\set Score.proportionalNotationDuration = #(ly:make-moment 1/80)",
#                 site="before",
#             ),
#             abjad.LilyPondLiteral(
#                 r"\set Score.proportionalNotationDuration = #(ly:make-moment 1/40)",
#                 site="absolute_after",
#             ),
#         ],
#         selector=trinton.select_leaves_by_index([0]),
#         tag=abjad.Tag("+SCORE"),
#     ),
#     voice=score["Global Context"],
# )

# trinton.make_music(
#     lambda _: trinton.select_target(_, (8,)),
#     trinton.attachment_command(
#         attachments=[abjad.LilyPondLiteral([r"\magnifyStaff #7/8"], site="before")],
#         selector=trinton.select_leaves_by_index([0]),
#     ),
#     voice=score["cello 2 voice temp"],
# )

# trinton.make_music(
#     lambda _: trinton.select_target(_, (10,)),
#     trinton.attachment_command(
#         attachments=[
#             abjad.LilyPondLiteral([r"\magnifyStaff #1"], site="absolute_after")
#         ],
#         selector=trinton.select_leaves_by_index([-1], grace=False),
#     ),
#     voice=score["cello lower voice"],
# )
#
# for voice_name in ["violin 1 bow voice", "violin 4 voice", "viola 2 voice temp 2"]:
#     trinton.make_music(
#         lambda _: trinton.select_target(_, (8, 10)),
#         trinton.attachment_command(
#             attachments=[abjad.LilyPondLiteral([r"\magnifyStaff #7/8"], site="before")],
#             selector=trinton.select_leaves_by_index([0]),
#         ),
#         trinton.attachment_command(
#             attachments=[
#                 abjad.LilyPondLiteral([r"\magnifyStaff #1"], site="absolute_after")
#             ],
#             selector=trinton.select_leaves_by_index([-1]),
#         ),
#         voice=score[voice_name],
#     )

# extract parts

trinton.extract_parts(score=score)

# render file

trinton.render_file(
    score=score,
    segment_path="/Users/trintonprater/scores/eschaton/eschaton/sections/03c",
    build_path="/Users/trintonprater/scores/eschaton/eschaton/build",
    segment_name="03c",
    # segment_name="03",
    includes=[
        "/Users/trintonprater/scores/eschaton/eschaton/build/section-stylesheet.ily",
        "/Users/trintonprater/abjad/abjad/scm/abjad.ily",
    ],
)
