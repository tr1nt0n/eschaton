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

score = library.eschaton_score([(1, 8) for _ in range(36)])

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

## FORM NOTES ##

# mm 1 - 11 harmonic glissandi start QUIET as clicks with little glissando tails that grow
# longer and louder as the clicks become sparser and quieter
# mm 12 - 36 Once the glissandi are in full force, raise in pitch (moaning contour) while diminishing in volume
# ^^^ GRADUALLY BECOME HOMORHYTHMIC W FIGURES AND EACH OTHER SO THEY CAN BE
# HOMORHYTHMIC WITH VIBRATO STUFF LATER ON

# meter

# figures meter

# mm 1 - 11 polyphonic and unpredictable length

for voice_name, divisions, index in zip(
    ["altoflute voice", "bassclarinet voice", "contrabass voice"],
    [(4, 7), (4, 3, 4), (7, 4)],
    [2, 1, 2],
):
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 11)),
        evans.RhythmHandler(meter.write_meter(index=index, attack_limit=3)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor(divisions),
    )

# mm 12 - 24 heterophonic, elongating, raising in pitch

## NOTE: for heterophony, when choosing your partitions, tier the instruments
## according to density per division and never allow all instruments to have the
## same density

for voice_name in [
    "viola voice",
    "altoflute voice",
    "bassclarinet voice",
    "violin voice",
    "cello voice",
    "contrabass voice",
    "percussion 1 voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (12, 24)),
        evans.RhythmHandler(meter.write_meter(index=0, attack_limit=2)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((3, 4, 6)),
    )

# mm 25 - 36 homophonic, very long, very high

for voice_name in [
    "oboe voice",
    "viola voice",
    "percussion 1 voice",
    "violin voice",
    "cello voice",
    "contrabass voice",
    "bassclarinet voice",
    "altoflute voice",
    "percussion 2 voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (25, 36)),
        evans.RhythmHandler(meter.write_meter(index=0, attack_limit=1)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_sixteenths_preprocessor((7, 7, 10)),
    )

# click meter

for voice_name, divisions, index in zip(
    ["piano 1 voice", "percussion 2 voice", "viola voice"],
    [(4, 7), (4, 3, 4), (7, 4)],
    [2, 1, 2],
):
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 11)),
        evans.RhythmHandler(meter.write_meter(index=index, attack_limit=3)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor(divisions),
    )

# harmonic glissandi meter

for voice_name, divisions, index in zip(
    ["violin voice", "cello voice", "percussion 1 voice"],
    [(4, 7), (4, 3, 4), (7, 4)],
    [2, 1, 2],
):
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 11)),
        evans.RhythmHandler(meter.write_meter(index=index, attack_limit=3)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor(divisions),
    )

# rhythms

# harmonic glissandi rhythms

for voice_name, stage in zip(
    ["percussion 1 voice", "violin voice", "cello voice"], [1, 3, 2]
):
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 11)),
        rhythm.rhythm_1(stage=stage, invert_rest=True),
        voice=score[voice_name],
    )

    measure_selector = lambda _: trinton.select_target(_, (1, 11))

    measures = measure_selector(score[voice_name])

    for logical_tie in abjad.select.logical_ties(measures, pitched=True):
        tie_duration = abjad.get.duration(
            abjad.select.leaves(logical_tie), preprolated=True
        )
        tuplet = rmakers.tuplet([tie_duration], [(1, 1)])
        abjad.mutate.replace(logical_tie, tuplet)

    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 11)),
        rmakers.rewrite_dots,
        rmakers.rewrite_sustained,
        trinton.respell_tuplets_command(rewrite_brackets=False),
        rmakers.trivialize,
        rmakers.extract_trivial,
        trinton.respell_tuplets_command(rewrite_brackets=False),
        voice=score[voice_name],
    )

trinton.make_music(
    lambda _: trinton.select_target(_, (2, 4)),
    trinton.respell_tuplets_by_hand(tuplets=[0, 1], multipliers=[(8, 9), (8, 9)]),
    voice=score["violin voice"],
)

for voice_name in ["percussion 1 voice", "cello voice"]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (12, 24)),
        rhythm.rhythm_3(
            instrument="strings",
            fuse_partitions=[2, 1],
            selector=trinton.logical_ties(pitched=True, grace=False),
        ),
        voice=score[voice_name],
    )

for voice_name in ["violin voice", "contrabass voice"]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (12, 24)),
        rhythm.rhythm_3(
            instrument="strings",
            fuse_partitions=[1, 2],
            selector=trinton.logical_ties(pitched=True, grace=False),
        ),
        voice=score[voice_name],
    )

for voice_name, stage in zip(
    ["violin voice", "contrabass voice", "percussion 1 voice", "cello voice"],
    itertools.cycle([1, 2]),
):
    trinton.make_music(
        lambda _: trinton.select_target(_, (12, 24)),
        rhythm.rhythm_1(stage=stage, invert_rest=True),
        voice=score[voice_name],
    )

    measure_selector = lambda _: trinton.select_target(_, (12, 24))

    measures = measure_selector(score[voice_name])

    for logical_tie in abjad.select.logical_ties(measures, pitched=True):
        tie_duration = abjad.get.duration(
            abjad.select.leaves(logical_tie), preprolated=True
        )
        tuplet = rmakers.tuplet([tie_duration], [(1, 1)])
        abjad.mutate.replace(logical_tie, tuplet)

    trinton.make_music(
        lambda _: trinton.select_target(_, (12, 24)),
        rmakers.rewrite_dots,
        rmakers.rewrite_sustained,
        trinton.respell_tuplets_command(rewrite_brackets=False),
        rmakers.trivialize,
        rmakers.extract_trivial,
        trinton.respell_tuplets_command(rewrite_brackets=False),
        voice=score[voice_name],
    )

# figure rhythms

for voice_name, voice_count, partitions in zip(
    [
        "altoflute voice",
        "bassclarinet voice",
        "contrabass voice",
    ],
    [2, 1, 3],
    [[2, 2, 3], [3, 5, 1], [3, 3]],
):
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 11)),
        rhythm.rhythm_5(
            stage=3,
            voice=voice_count,
            partitions=partitions,
            selector=trinton.logical_ties(pitched=True, grace=False),
        ),
        trinton.fuse_tuplet_rests_command(),
        voice=score[voice_name],
    )

abjad.mutate.replace(
    abjad.select.tuplet(score["contrabass voice"], 2),
    abjad.Tuplet("7:5", "c'8 c'8 ~ c'32 c'8 ~ c'32"),
)

abjad.mutate.replace(
    abjad.select.tuplet(score["contrabass voice"], 3),
    abjad.Tuplet("7:5", "c'8 ~ c'32 r8 r32 c'8"),
)

for voice_name, voice_count, partitions in zip(
    [
        "viola voice",
        "altoflute voice",
        "bassclarinet voice",
    ],
    [1, 2, 3],
    [[3, 2, 1], [1, 3, 2], [2, 3, 1]]
    # [[3, 2, 1], [3, 2, 1], [3, 2, 1]]
):
    trinton.make_music(
        lambda _: trinton.select_target(_, (12, 24)),
        rhythm.rhythm_5(
            stage=3,
            voice=voice_count,
            partitions=partitions,
            selector=trinton.logical_ties(pitched=True, grace=False),
        ),
        trinton.fuse_tuplet_rests_command(),
        voice=score[voice_name],
    )

for voice_name, voice_number in zip(
    [
        "oboe voice",
        "viola voice",
        "percussion 1 voice",
        "violin voice",
        "cello voice",
        "contrabass voice",
        "bassclarinet voice",
        "altoflute voice",
        "percussion 2 voice",
    ],
    itertools.cycle([2, 1, 3]),
):
    trinton.make_music(
        lambda _: trinton.select_target(_, (25, 36)),
        rhythm.rhythm_5(
            stage=3,
            voice=voice_number,
            partitions=[3],
            selector=trinton.logical_ties(pitched=True, grace=False),
        ),
        trinton.fuse_tuplet_rests_command(),
        voice=score[voice_name],
    )

# click rhythms

for voice_name in ["piano 1 voice", "percussion 2 voice", "viola voice"]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 11)),
        rhythm.rhythm_3(
            instrument="piano",
        ),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor(divisions),
    )


# rewrite time signatures

trinton.change_time_signatures(
    score=score,
    global_context="Global Context",
    measure_range=(1, 36),
    replacement_signatures=[
        (4, 8),
        (3, 8),
        (4, 8),
        (5, 8),
        (5, 8),
        (3, 8),
        (7, 16),
        (7, 16),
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
        lambda _: trinton.select_target(_, (1, 9)),
        trinton.rewrite_meter_command(boundary_depth=-1),
        voice=score[voice_name],
    )

# pitching and attachments

# flute pitching


trinton.make_music(
    lambda _: trinton.select_target(_, (1, 9)),
    evans.PitchHandler(
        pitch.return_material_5_pitches(index=24, guitar=False, harp=False)
    ),
    trinton.octavation(
        octave=1,
        selector=trinton.select_logical_ties_by_index(
            [4, 7, 22, 23], pitched=True, grace=False
        ),
    ),
    trinton.octavation(
        octave=2,
        selector=trinton.select_logical_ties_by_index(
            [24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36],
            pitched=True,
            grace=False,
        ),
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.leaves(grace=False),
    #     # selector=trinton.pleaves(grace=False),
    #     selector=trinton.logical_ties(first=True, pitched=True, grace=False),
    #     direction=abjad.DOWN
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [
                0,
                1,
                2,
                5,
                6,
                7,
                11,
                13,
                16,
                19,
                21,
                22,
                23,
                25,
                26,
                28,
                29,
                33,
                34,
                38,
                39,
                42,
            ]
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index(
            [
                35,
                36,
            ]
        ),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_leaves_by_index(
            [0, 1, 2, 3, 4, 7, 9, 12, 13, 17, 24, 27, 28, 29, 30, 31, 32, 39],
            pitched=True,
            grace=False,
        ),
        # direction=abjad.DOWN,
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_leaves_by_index(
            [18, 23],
            pitched=True,
        ),
        direction=abjad.DOWN,
    ),
    library.smorzando(
        selector=trinton.select_leaves_by_index(
            [0],
            pitched=True,
            grace=False,
        ),
        angles=6,
        padding=0,
        direction=abjad.UP,
    ),
    library.smorzando(
        selector=trinton.select_leaves_by_index(
            [2],
            pitched=True,
            grace=False,
        ),
        angles=3,
        padding=0,
        direction=abjad.UP,
    ),
    library.smorzando(
        selector=trinton.select_leaves_by_index(
            [8],
            pitched=True,
            grace=False,
        ),
        angles=6,
        padding=0,
        direction=abjad.UP,
    ),
    library.smorzando(
        selector=trinton.select_leaves_by_index(
            [9],
            pitched=True,
            grace=False,
        ),
        angles=33,
        padding=0,
        direction=abjad.UP,
    ),
    library.smorzando(
        selector=trinton.select_leaves_by_index(
            [18],
            pitched=True,
            grace=False,
        ),
        angles=5,
        padding=0,
        direction=abjad.UP,
    ),
    library.smorzando(
        selector=trinton.select_leaves_by_index(
            [20],
            pitched=True,
            grace=False,
        ),
        angles=14,
        padding=0,
        direction=abjad.UP,
    ),
    trinton.change_notehead_command(
        notehead="la",
        selector=trinton.logical_ties(
            exclude=[
                4,
                5,
                6,
                7,
                22,
                23,
                24,
                25,
                26,
                27,
                28,
                29,
                30,
                31,
                32,
                33,
                34,
                35,
                36,
            ],
            pitched=True,
            grace=False,
        ),
    ),
    # # trinton.aftergrace_command(
    # #     invisible=True,
    # #     selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    # # ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="Air",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=12.5,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index(
            [
                0,
                5,
            ],
            grace=False,
        ),
        right_padding=-2,
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="Air",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=11.75,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index(
            [
                10,
                20,
            ],
            grace=False,
        ),
        right_padding=-2,
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="Air",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=10.75,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([21, 27], grace=False),
        right_padding=-2,
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.Dynamic("mf"), abjad.Dynamic("pp"), abjad.Dynamic("mp")],
        selector=trinton.select_logical_ties_by_index(
            [4, 8, 22], first=True, pitched=True, grace=False
        ),
    ),
    voice=score["altoflute voice"],
)

# oboe pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (7, 9)),
    evans.PitchHandler(pitch.return_material_5_pitches(index=41)),
    trinton.octavation(octave=1, selector=trinton.logical_ties(pitched=True)),
    trinton.octavation(
        octave=1,
        selector=trinton.select_logical_ties_by_index(
            [3, 5], pitched=True, grace=False
        ),
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True, grace=False),
    #     selector=trinton.leaves(grace=False)
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index([0, 5, 6, 9], grace=False),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
        ],
        selector=trinton.select_leaves_by_index([2, 3]),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_leaves_by_index(
            [0, 2, 3, 6, 7, 9], pitched=True, grace=False
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic("pp")],
        selector=trinton.select_leaves_by_index([0], pitched=True, grace=False),
    ),
    voice=score["oboe voice"],
)


# clarinet pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 9)),
    evans.PitchHandler(pitch.return_material_5_pitches(index=41)),
    trinton.octavation(octave=-2, selector=trinton.logical_ties(pitched=True)),
    trinton.octavation(
        octave=1,
        selector=trinton.select_logical_ties_by_index([36], pitched=True, grace=False),
    ),
    trinton.octavation(
        octave=1,
        selector=trinton.select_logical_ties_by_index(
            list(range(18, 35)), pitched=True, grace=False
        ),
    ),
    trinton.octavation(
        octave=2,
        selector=trinton.select_logical_ties_by_index(
            [35, 37, 38, 39, 40, 42, 44, 46, 47, 48, 49], pitched=True, grace=False
        ),
    ),
    trinton.octavation(
        octave=3,
        selector=trinton.select_logical_ties_by_index(
            [41, 43, 45], pitched=True, grace=False
        ),
    ),
    # trinton.attachment_command(
    #     attachments=[
    #         abjad.Clef("bass")
    #     ],
    #     selector=trinton.select_logical_ties_by_index([6], first=True, pitched=True, grace=False)
    # ),
    library.transposition(
        instrument="bass clarinet", selector=trinton.logical_ties(pitched=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.leaves(grace=False),
    #     # selector=trinton.pleaves(grace=False),
    #     selector=trinton.logical_ties(first=True, pitched=True, grace=False),
    #     direction=abjad.DOWN
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [
                0,
                4,
                5,
                7,
                8,
                10,
                11,
                15,
                17,
                22,
                24,
                25,
                26,
                27,
                28,
                30,
                31,
                37,
                38,
                39,
                40,
                42,
                43,
                47,
                49,
                50,
                51,
                56,
                57,
                60,
            ],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=2),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
        ],
        selector=trinton.select_leaves_by_index(
            [
                1,
                2,
                20,
                21,
                32,
                33,
                35,
                36,
                53,
                54,
            ],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_leaves_by_index(
            [
                0,
                1,
                2,
                4,
                5,
                7,
                8,
                13,
                14,
                19,
                20,
                22,
                23,
                29,
                30,
                35,
                36,
                41,
                42,
                43,
                44,
                46,
                47,
                53,
            ],
            grace=False,
            pitched=True,
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.LilyPondLiteral(r"\half-air", site="before")],
        selector=trinton.pleaves(
            exclude=[
                5,
                6,
                7,
                8,
                9,
                10,
                11,
                12,
                13,
                42,
                43,
                44,
                45,
                46,
                47,
                48,
                49,
                50,
                51,
                52,
                53,
                54,
                55,
            ]
        ),
    ),
    trinton.tremolo_command(
        selector=trinton.pleaves(
            exclude=[
                5,
                6,
                7,
                8,
                9,
                10,
                11,
                12,
                13,
                42,
                43,
                44,
                45,
                46,
                47,
                48,
                49,
                50,
                51,
                52,
                53,
                54,
                55,
            ]
        )
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="1/2 air + fluttertongue",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=12,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([0, 6], grace=False),
        right_padding=-2,
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="1/2 air + fluttertongue",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=10.75,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([17, 48], grace=False),
        right_padding=-2,
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [abjad.Dynamic("mf"), abjad.Dynamic("pp"), abjad.Dynamic("p")]
        ),
        selector=trinton.select_logical_ties_by_index(
            [5, 14, 39], first=True, pitched=True
        ),
    ),
    voice=score["bassclarinet voice"],
)

# piano pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 3)),
    evans.PitchHandler([["c'''''", "b''''", "as''''"]]),
    trinton.ottava_command(
        octave=2, selector=trinton.select_leaves_by_index([0, -1], pitched=True)
    ),
    trinton.attachment_command(
        attachments=[
            abjad.Articulation("stopped"),
            abjad.Arpeggio(),
        ],
        selector=trinton.logical_ties(first=True, pitched=True, grace=False),
    ),
    trinton.change_notehead_command(
        notehead="cross", selector=trinton.pleaves(grace=False)
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation(">")],
        selector=trinton.logical_ties(first=True, pitched=True, grace=False),
    ),
    trinton.tremolo_command(selector=trinton.pleaves()),
    voice=score["piano 1 voice"],
)

# percussion 1 pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 9)),
    library.moaning_graces(),
    evans.PitchHandler(
        [
            "e'",
            "a'",
            "e'",
            "e'",
            "a'",
            "e'",
            "e'",
            "a'",
            "e'",
            "g'",
            "e''",
            "g'",
            "g'",
            "e''",
            "g'",
            "f'",
            "b'",
            "f'",
            "c'",
            "a'",
            "c'",
            "c'",
            "a'",
            "c'",
            "d'",
            "c''",
            "d'",
            "f'",
            "e''",
            "f'",
            "b'",
            "e''",
            "a''",
            "b'",
            "f''",
            "d''",
            "b''",
            "g''",
            "c'''",
            "a''",
            "b''",
            "f'''",
        ],
    ),
    library.contiguous_slurs(),
    # trinton.annotate_leaves_locally(selector=trinton.leaves(grace=False)),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [
                0,
                1,
                3,
                5,
                6,
                7,
                8,
                9,
                10,
                13,
                15,
                17,
                18,
                20,
                21,
                23,
                24,
                25,
                26,
                27,
                28,
                29,
                31,
                32,
                34,
                38,
                40,
                41,
                45,
                50,
                51,
                54,
            ],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
        ],
        selector=trinton.select_leaves_by_index([47, 48], grace=False),
    ),
    trinton.continuous_glissando(selector=trinton.pleaves(), zero_padding=True),
    trinton.linear_attachment_command(
        attachments=[
            trinton.boxed_markup(
                string=r"w/ soft yarn mallets",
                column="\center-column",
                font_name="Bodoni72 Book Italic",
                fontsize=0,
                string_only=False,
            ),
        ],
        selector=trinton.select_logical_ties_by_index(
            [0], first=True, pitched=True, grace=False
        ),
        direction=abjad.UP,
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic("p")],
        selector=trinton.select_leaves_by_index([0], pitched=True, grace=False),
    ),
    voice=score["percussion 1 voice"],
)

# percussion 2 pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 3)),
    evans.PitchHandler(pitch_list=["ef'''"]),
    trinton.IntermittentVoiceHandler(
        evans.RhythmHandler(
            evans.tuplet(
                [(1, -2, 1, -2, 1, -1), (1, -1, 1, -1, 1, -1), (1, -1, 1, -2, 1, -2)]
            )
        ),
        direction=abjad.DOWN,
        voice_name="handle voice",
        temp_name="temp 1",
        preprocessor=trinton.fuse_eighths_preprocessor(
            (
                4,
                3,
                4,
            )
        ),
    ),
    voice=score["percussion 2 voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 3)),
    trinton.tremolo_command(selector=trinton.pleaves()),
    trinton.attachment_command(
        attachments=[abjad.Articulation(">")],
        selector=trinton.logical_ties(first=True, pitched=True, grace=False),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"(Bristle-stick tremolo)",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=14,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([0, -1], pitched=True),
        right_padding=4,
        command="One",
    ),
    voice=score["percussion 2 voice temp 1"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 3)),
    trinton.rewrite_meter_command(boundary_depth=-2),
    evans.PitchHandler(["a"]),
    trinton.invisible_tuplet_brackets(),
    trinton.invisible_rests(),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\override Voice.NoteHead.no-ledgers = ##t", site="before"
            )
        ],
        selector=trinton.select_leaves_by_index([0]),
    ),
    trinton.tremolo_command(selector=trinton.pleaves()),
    trinton.change_notehead_command(notehead="cross", selector=trinton.pleaves()),
    voice=score["handle voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (7, 9)),
    library.moaning_graces(),
    evans.PitchHandler(
        ["f", "b", "e'", "e'", "c''", "g'", "f''", "b'", "b''", "f''", "b''", "a'''"],
    ),
    library.contiguous_slurs(),
    trinton.linear_attachment_command(
        attachments=[
            abjad.bundle(
                trinton.boxed_markup(
                    string=r"w/ soft yarn mallets",
                    column="\center-column",
                    font_name="Bodoni72 Book Italic",
                    fontsize=0,
                    string_only=False,
                ),
                abjad.Tweak(r"- \tweak padding #11"),
            ),
        ],
        selector=trinton.select_logical_ties_by_index(
            [0], first=True, pitched=True, grace=False
        ),
        direction=abjad.UP,
    ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.pleaves()
    #     selector=trinton.leaves(grace=False)
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index([0, 5, 6, 9], grace=False),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
        ],
        selector=trinton.select_leaves_by_index([2, 3], grace=False),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartPianoPedal(), abjad.StopPianoPedal()]),
        selector=trinton.select_leaves_by_index([0, 3, 4, 11, 12, -1], pitched=True),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"Motor ON 5%",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=11,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([0, -1]),
        right_padding=2,
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic("p")],
        selector=trinton.select_leaves_by_index([0], pitched=True, grace=False),
    ),
    voice=score["percussion 2 voice"],
)

# violin pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 9)),
    evans.PitchHandler(
        [
            ["c'''", "d'''"],
            ["dqf'''", "eqf'''"],
            # ["c'''", "d'''"],
            ["c'''", "d'''"],
            ["dqf'''", "eqf'''"],
            # ["c'''", "d'''"],
            ["dqf'''", "eqf'''"],
            ["ef'''", "f'''"],
            # ["dqf'''", "eqf'''"],
            ["dqf'''", "eqf'''"],
            ["ef'''", "f'''"],
            # ["dqf'''", "eqf'''"],
            ["dqf'''", "eqf'''"],
            ["ef'''", "f'''"],
            # ["dqf'''", "eqf'''"],
            ["b''", "cqs'''"],
            ["c'''", "dqf'''"],
            # ["b''", "cqs'''"],
            ["gqs", "a"],
            ["aqf", "bf"],
            # ["gqs", "a"],
            ["gqs", "a"],
            ["aqf", "bf"],
            # ["gqs", "a"],
            ["a", "bf"],
            ["cqf'", "df'"],
            # ["gqs", "a"],
            ["a", "bf"],
            ["cqf'", "df'"],
            # ["gqs", "a"],
            ["bf", "c'"],
            ["c'", "dqs'"],
            # ["f'", "gqf'"],
            ["f'", "gqf'"],
            ["as'", "b'"],
            ["gqs'", "a'"],
            ["b'", "cqs''"],
            ["aqs'", "bf'"],
            ["c''", "df''"],
            # ["bqs'", "c''"],
            ["ef''", "f''"],
            # ["aqf''", "bf''"]
        ],
    ),
    rhythm.harmonic_glissando_ricochet(
        ricochet_selector=trinton.select_logical_ties_by_index(
            [0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 28], pitched=True, grace=False
        ),
        voice_label=2,
    ),
    voice=score["violin voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 9)),
    library.moaning_graces(),
    trinton.pitch_with_selector_command(
        pitch_list=[
            # ["c'''", "d'''"],
            # ["dqf'''", "eqf'''"],
            ["c'''", "d'''"],
            # ["c'''", "d'''"],
            # ["dqf'''", "eqf'''"],
            ["c'''", "d'''"],
            # ["dqf'''", "eqf'''"],
            # ["ef'''", "f'''"],
            ["dqf'''", "eqf'''"],
            # ["dqf'''", "eqf'''"],
            # ["ef'''", "f'''"],
            ["dqf'''", "eqf'''"],
            # ["dqf'''", "eqf'''"],
            # ["ef'''", "f'''"],
            ["dqf'''", "eqf'''"],
            # ["b''", "cqs'''"],
            # ["c'''", "dqf'''"],
            ["b''", "cqs'''"],
            # ["gqs", "a"],
            # ["aqf", "bf"],
            ["gqs", "a"],
            # ["gqs", "a"],
            # ["aqf", "bf"],
            ["gqs", "a"],
            # ["a", "bf"],
            # ["cqf'", "df'"],
            ["gqs", "a"],
            # ["a", "bf"],
            # ["cqf'", "df'"],
            ["gqs", "a"],
            # ["bf", "c'"],
            # ["c'", "dqs'"],
            ["f'", "gqf'"],
            # ["f'", "gqf'"],
            # ["as'", "b'"],
            # ["gqs'", "a'"],
            # ["b'", "cqs''"],
            # ["aqs'", "bf'"],
            # ["c''", "df''"],
            ["bqs'", "c''"],
            # ["ef''", "f''"],
            ["aqf''", "bf''"],
        ],
        selector=trinton.pleaves(grace=True),
    ),
    trinton.change_lines(
        lines=5,
        clef="treble",
    ),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(r"\revert Staff.Clef.stencil", site="before")
        ],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    library.contiguous_slurs(),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True, grace=False)
    #     # selector=trinton.leaves(grace=False),
    #     selector=trinton.pleaves(),
    #     direction=abjad.DOWN
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [
                0,
                2,
                3,
                5,
                6,
                8,
                9,
                10,
                11,
                12,
                13,
                15,
                16,
                18,
                19,
                21,
                22,
                23,
                24,
                26,
                27,
                28,
                30,
                33,
                34,
                36,
                38,
                43,
                44,
                47,
            ],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
        ],
        selector=trinton.select_leaves_by_index(
            [
                4,
                7,
                40,
                41,
            ],
            grace=False,
        ),
    ),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Voice.TupletBracket.padding = #4.5", site="before"
            )
        ],
        selector=trinton.select_tuplets_by_index([4]),
    ),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Slur.positions = #'(-30 . -30)", site="before"
            )
        ],
        selector=trinton.select_leaves_by_index(
            [0, 3, 6, 13, 16, 19, 30, 38], grace=False
        ),
    ),
    trinton.continuous_glissando(selector=trinton.pleaves(), zero_padding=True),
    library.multiple_muting(),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="IV",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=6.5,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([19, -1], pitched=True),
        right_padding=2,
        command="One",
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="1/2 CLT",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([36, -1], pitched=True),
        right_padding=2,
        command="Two",
    ),
    trinton.attachment_command(
        attachments=[trinton.make_custom_dynamic("mfp")],
        selector=trinton.select_logical_ties_by_index(
            [0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 28],
            first=True,
            pitched=True,
            grace=False,
        ),
    ),
    trinton.manual_beam_positions(
        positions=(-3, -7),
        selector=trinton.select_leaves_by_index([13, 15], grace=False),
    ),
    voice=score["ricochet 2 lower voice"],
)

# viola pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 3)),
    trinton.change_lines(
        lines=1,
        clef="percussion",
    ),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(r"\override Staff.Clef.stencil = ##f", site="before")
        ],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    trinton.change_notehead_command(
        notehead="cross", selector=trinton.pleaves(grace=False)
    ),
    trinton.tremolo_command(selector=trinton.pleaves(grace=False)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation(">")],
        selector=trinton.logical_ties(first=True, pitched=True, grace=False),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="CLB on the bridge",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=3.25,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=1,
    ),
    voice=score["viola voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (4, 9)),
    evans.PitchHandler(
        pitch.return_material_5_pitches(index=28, guitar=False, harp=False)
    ),
    trinton.octavation(
        octave=-1,
        selector=trinton.select_logical_ties_by_index(
            [0, 1, 2, 4, 5, 7, 8, 9], pitched=True, grace=False
        ),
    ),
    trinton.octavation(
        octave=1,
        selector=trinton.select_logical_ties_by_index(
            [14, 16, 17, 18, 19, 20, 21, 22, 23], pitched=True, grace=False
        ),
    ),
    trinton.octavation(
        octave=2,
        selector=trinton.select_logical_ties_by_index([24], pitched=True, grace=False),
    ),
    # trinton.annotate_leaves_locally(
    #     selector=trinton.leaves(grace=False),
    #     # selector=trinton.pleaves(grace=False),
    #     # selector=trinton.logical_ties(first=True, pitched=True, grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.change_lines(
        lines=5,
        clef="alto",
    ),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(r"\revert Staff.Clef.stencil", site="before")
        ],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [0, 4, 5, 7, 8, 10, 11, 14, 17, 18, 19, 23, 24, 27], grace=False
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index([1, 2, 20, 21], grace=False),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_leaves_by_index(
            [0, 1, 2, 7, 8, 13, 16, 17, 18, 20, 21, 25], pitched=True
        ),
        # direction=abjad.UP,
    ),
    trinton.change_notehead_command(
        notehead="half-harmonic",
        selector=trinton.logical_ties(
            exclude=[14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24],
            pitched=True,
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [
                abjad.Articulation("punta-to-talon"),
                abjad.bundle(
                    abjad.Articulation("talon-to-punta"),
                    abjad.Tweak(r"- \tweak padding #0.75"),
                ),
            ]
        ),
        selector=trinton.select_leaves_by_index(
            [
                0,
                2,
                8,
            ],
            pitched=True,
        ),
        direction=abjad.UP,
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="MST",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13.25,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([0, 16]),
        right_padding=-2,
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [
                abjad.LilyPondLiteral(
                    r"\override Staff.TupletBracket.padding = #3.5", site="before"
                ),
                abjad.LilyPondLiteral(
                    r"\revert Staff.TupletBracket.padding", site="before"
                ),
            ]
        ),
        selector=trinton.select_tuplets_by_index([1, 2, 3, 4]),
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.Dynamic("pp"), abjad.Dynamic("p")],
        selector=trinton.select_logical_ties_by_index(
            [0, 14], first=True, pitched=True
        ),
    ),
    voice=score["viola voice"],
)

# cello pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 9)),
    evans.PitchHandler(
        [
            ["a''", "b''"],
            ["b''", "cqs'''"],
            # ["a''", "b''"],
            ["a''", "b''"],
            ["b''", "cqs'''"],
            # ["a''", "b''"],
            ["b''", "cqs'''"],
            ["cs'''", "d'''"],
            # ["b''", "cqs'''"],
            ["b''", "cqs'''"],
            ["cs'''", "d'''"],
            # ["b''", "cqs'''"],
            ["b''", "cqs'''"],
            ["cs'''", "d'''"],
            # ["b''", "cqs'''"],
            ["b''", "cqs'''"],
            ["cs'''", "d'''"],
            # ["b''", "cqs'''"],
            ["b''", "cqs'''"],
            ["cs'''", "d'''"],
            # ["b''", "cqs'''"],
            ["a''", "bf''"],
            ["bqf''", "c'''"],
            # ["a''", "bf''"],
            ["a''", "bf''"],
            ["bqf''", "c'''"],
            # ["a''", "bf''"],
            ["cqs,", "d,"],
            ["d,", "ef,"],
            # ["cqs,", "d,"],
            ["cqs,", "d,"],
            ["d,", "ef,"],
            # ["cqs,", "d,"],
            ["ef,", "f,"],
            ["a,", "bqf,"],
            # ["ef,", "f,"],
            ["ef,", "f,"],
            ["a,", "bqf,"],
            # ["ef,", "f,"],
            ["gs,", "a,"],
            ["aqs,", "b,"],
            # ["e", "f"],
            ["fs", "g"],
            ["gs", "bf"],
            ["gs", "a"],
            ["bqs", "c'"],
            ["a", "b"],
            ["c'", "dqf'"],
            # ["b", "cqs'"],
            ["eqf'", "f'"],
            # ["af'", "bf'"]
        ],
    ),
    trinton.change_lines(
        lines=5,
        clef="treble",
    ),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(r"\revert Staff.Clef.stencil", site="before")
        ],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    # trinton.annotate_leaves_locally(selector=trinton.logical_ties(first=True, pitched=True, grace=False)),
    trinton.linear_attachment_command(
        attachments=[abjad.Clef("bass")],
        selector=trinton.select_logical_ties_by_index(
            [18], first=True, pitched=True, grace=False
        ),
    ),
    rhythm.harmonic_glissando_ricochet(
        ricochet_selector=trinton.select_logical_ties_by_index(
            [0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 34],
            pitched=True,
            grace=False,
        ),
        voice_label=3,
    ),
    voice=score["cello voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 9)),
    library.moaning_graces(),
    trinton.pitch_with_selector_command(
        pitch_list=[
            # ["a''", "b''"],
            # ["b''", "cqs'''"],
            ["a''", "b''"],
            # ["a''", "b''"],
            # ["b''", "cqs'''"],
            ["a''", "b''"],
            # ["b''", "cqs'''"],
            # ["cs'''", "d'''"],
            ["b''", "cqs'''"],
            # ["b''", "cqs'''"],
            # ["cs'''", "d'''"],
            ["b''", "cqs'''"],
            # ["b''", "cqs'''"],
            # ["cs'''", "d'''"],
            ["b''", "cqs'''"],
            # ["b''", "cqs'''"],
            # ["cs'''", "d'''"],
            ["b''", "cqs'''"],
            # ["b''", "cqs'''"],
            # ["cs'''", "d'''"],
            ["b''", "cqs'''"],
            # ["a''", "bf''"],
            # ["bqf''", "c'''"],
            ["a''", "bf''"],
            # ["a''", "bf''"],
            # ["bqf''", "c'''"],
            ["a''", "bf''"],
            # ["cqs,", "d,"],
            # ["d,", "ef,"],
            ["cqs,", "d,"],
            # ["cqs,", "d,"],
            # ["d,", "ef,"],
            ["cqs,", "d,"],
            # ["ef,", "f,"],
            # ["a,", "bqf,"],
            ["ef,", "f,"],
            # ["ef,", "f,"],
            # ["a,", "bqf,"],
            ["ef,", "f,"],
            # ["gs,", "a,"],
            # ["aqs,", "b,"],
            ["e", "f"],
            # ["fs", "g"],
            # ["gs", "bf"],
            # ["gs", "a"],
            # ["bqs", "c'"],
            # ["a", "b"],
            # ["c'", "dqf'"],
            ["b", "cqs'"],
            # ["eqf'", "f'"],
            ["af'", "bf'"],
        ],
        selector=trinton.pleaves(grace=True),
    ),
    library.contiguous_slurs(),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True, grace=False)
    #     # selector=trinton.leaves(grace=False),
    #     selector=trinton.pleaves(),
    #     direction=abjad.DOWN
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
                8,
                9,
                11,
                12,
                14,
                15,
                17,
                18,
                20,
                21,
                22,
                23,
                24,
                25,
                26,
                27,
                29,
                30,
                32,
                36,
                37,
                39,
                43,
                44,
                47,
            ],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index([40, 41], grace=False),
    ),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Voice.TupletBracket.padding = #7", site="before"
            )
        ],
        selector=trinton.select_tuplets_by_index([7]),
    ),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Slur.positions = #'(-30 . -30)", site="before"
            )
        ],
        selector=trinton.select_leaves_by_index(
            [
                6,
                9,
                12,
                15,
                18,
                27,
                30,
                39,
            ],
            grace=False,
        ),
    ),
    trinton.continuous_glissando(selector=trinton.pleaves(), zero_padding=True),
    library.multiple_muting(),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="IV",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=7.5,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([27, -1], pitched=True),
        right_padding=2,
        command="One",
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="1/2 CLT",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=14.5,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([39, -1], pitched=True),
        right_padding=2,
        command="Two",
    ),
    trinton.attachment_command(
        attachments=[trinton.make_custom_dynamic("mfp")],
        selector=trinton.select_logical_ties_by_index(
            [0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 34],
            first=True,
            pitched=True,
            grace=False,
        ),
    ),
    voice=score["ricochet 3 lower voice"],
)

# contrabass pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 3)),
    evans.PitchHandler(
        pitch.return_material_5_pitches(index=10, guitar=False, harp=False)
    ),
    trinton.octavation(
        octave=-1,
        selector=trinton.select_logical_ties_by_index(
            list(range(0, 4)), pitched=True, grace=False
        ),
    ),
    trinton.octavation(
        octave=-2,
        selector=trinton.select_logical_ties_by_index(
            list(range(4, 8)), pitched=True, grace=False
        ),
    ),
    trinton.octavation(
        octave=-1,
        selector=trinton.select_logical_ties_by_index(
            list(range(8, 18)), pitched=True, grace=False
        ),
    ),
    # trinton.annotate_leaves_locally(
    #     selector=abjad.select.leaves
    #     # selector=trinton.pleaves(grace=False),
    #     # selector=trinton.logical_ties(first=True, pitched=True, grace=False)
    # ),
    trinton.attachment_command(
        attachments=[abjad.Clef("bass")],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index([0, 6, 7, 13, 16, 21, 23, 27]),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=4, right=2),
            abjad.BeamCount(left=4, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=2),
            abjad.BeamCount(left=3, right=2),
            abjad.BeamCount(left=2, right=3),
        ],
        selector=trinton.select_leaves_by_index([1, 3, 4, 9, 19, 20, 24, 25]),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_leaves_by_index(
            [2, 5, 14, 16, 17, 18, 19, 20, 21, 23], pitched=True
        ),
        direction=abjad.UP,
    ),
    trinton.change_notehead_command(
        notehead="half-harmonic",
        selector=trinton.logical_ties(exclude=[4, 5, 6, 7], pitched=True, grace=False),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [
                abjad.bundle(
                    abjad.Articulation("talon-to-punta"),
                    abjad.Tweak(r"- \tweak padding #0.75"),
                ),
                abjad.Articulation("punta-to-talon"),
            ]
        ),
        selector=trinton.select_leaves_by_index(
            [0, 2, 6, 7, 9, 11, 13, 14, 17, 19, 21], pitched=True
        ),
        direction=abjad.UP,
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation(">")],
        selector=trinton.select_logical_ties_by_index(
            [4, 5, 6, 7], pitched=True, first=True, grace=False
        ),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="IV",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=11.25,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([6, 12], pitched=True),
        right_padding=2,
        command="One",
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="MST",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=7,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([0, 6]),
        right_padding=2,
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
        selector=trinton.select_leaves_by_index([16, 25, 25, 27]),
        style="solid-line-with-arrow",
        padding=11.25,
        right_padding=-1.5,
        direction=None,
        full_string=True,
        end_hook=True,
        end_hook_right_padding=2,
        command="Two",
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.Dynamic("mf"), abjad.Dynamic("pp")],
        selector=trinton.select_logical_ties_by_index([4, 8], first=True, pitched=True),
    ),
    voice=score["contrabass voice"],
)
#
# trinton.make_music(
#     lambda _: trinton.select_target(_, (4, 9)),
#     trinton.IntermittentVoiceHandler(
#         evans.RhythmHandler(
#             evans.tuplet(
#                 [
#                     (1, -2, 1, -1),
#                     (1, -2, 1, -1),
#                     (2, -1, 2, -3),
#                     (1, -2),
#                     (1, -3),
#                     (-1, 2, -5, 2),
#                     (-3, 2, -4, 1),
#                     (-9, 4, -2, 1),
#                     (-6, 1),
#                 ]
#             )
#         ),
#         direction=abjad.DOWN,
#         voice_name="ricochet voice",
#         temp_name="temp 1",
#         preprocessor=trinton.fuse_eighths_preprocessor((5, 5, 4, 3, 4, 4, 4, 4, 2)),
#     ),
#     voice=score["contrabass voice"]
# )

trinton.make_music(
    lambda _: trinton.select_target(_, (4, 9)),
    evans.PitchHandler(
        [
            ["eqs,", "f,"],
            ["fs,", "g,"],
            # ["eqs,", "f,"],
            ["eqs,", "f,"],
            ["fs,", "g,"],
            # ["eqs,", "f,"],
            ["fs,", "g,"],
            ["b,", "cqs"],
            # ["fs,", "g,"],
            ["fs,", "g,"],
            ["b,", "cqs"],
            # ["fs,", "g,"],
            ["g,", "aqf,"],
            ["a,", "bf,"],
            # ["dqs", "e"],
            ["e", "fqs"],
            ["fs", "gs"],
            ["eqs", "fs"],
            ["gs", "a"],
            ["fs", "g"],
            ["bqf", "c'"],
            # ["a", "bqf"],
            ["cqs'", "d'"],
            # ["fs'", "g'"],
        ],
    ),
    rhythm.harmonic_glissando_ricochet(
        ricochet_selector=trinton.select_logical_ties_by_index(
            [0, 2, 4, 6, 8, 10, 16], pitched=True, grace=False
        )
    ),
    voice=score["contrabass voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (4, 9)),
    library.moaning_graces(),
    trinton.pitch_with_selector_command(
        pitch_list=[
            # ["eqs,", "f,"],
            # ["fs,", "g,"],
            ["eqs,", "f,"],
            # ["eqs,", "f,"],
            # ["fs,", "g,"],
            ["eqs,", "f,"],
            # ["fs,", "g,"],
            # ["b,", "cqs"],
            ["fs,", "g,"],
            # ["fs,", "g,"],
            # ["b,", "cqs"],
            ["fs,", "g,"],
            # ["g,", "aqf,"],
            # ["a,", "bf,"],
            ["dqs", "e"],
            # ["e", "fqs"],
            # ["fs", "gs"],
            # ["eqs", "fs"],
            # ["gs", "a"],
            # ["fs", "g"],
            # ["bqf", "c'"],
            ["a", "bqf"],
            # ["cqs'", "d'"],
            ["fs'", "g'"],
        ],
        selector=trinton.pleaves(grace=True),
    ),
    library.contiguous_slurs(),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True, grace=False)
    #     # selector=trinton.leaves(grace=False),
    #     selector=trinton.pleaves(),
    #     direction=abjad.DOWN
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [0, 1, 3, 4, 6, 7, 10, 11, 14, 19, 20, 23], grace=False
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
        ],
        selector=trinton.select_leaves_by_index([16, 17], grace=False),
    ),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Voice.TupletBracket.padding = #6.5", site="before"
            )
        ],
        selector=trinton.select_tuplets_by_index([2]),
    ),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Slur.positions = #'(-30 . -30)", site="before"
            )
        ],
        selector=trinton.select_leaves_by_index([14], grace=False),
    ),
    trinton.continuous_glissando(selector=trinton.pleaves(), zero_padding=True),
    library.multiple_muting(),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="IV",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=7.5,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([0, -1], pitched=True),
        right_padding=2,
        command="One",
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="1/2 CLT",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13.5,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([14, -1], pitched=True),
        right_padding=2,
        command="Two",
    ),
    trinton.attachment_command(
        attachments=[trinton.make_custom_dynamic("mfp")],
        selector=trinton.select_logical_ties_by_index(
            [0, 2, 4, 6, 8, 10, 16], first=True, pitched=True, grace=False
        ),
    ),
    voice=score["ricochet 1 lower voice"],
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

trinton.make_music(
    lambda _: trinton.select_target(_, (6,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.BarLine.transparent = ##f", site="after"
            ),
            abjad.LilyPondLiteral(
                r"""\once \override Score.BarLine.glyph-name = ".|:" """,
                site="absolute_after",
            ),
        ],
        selector=trinton.select_leaves_by_index([-1]),
    ),
    voice=score["Global Context"],
)


trinton.make_music(
    lambda _: trinton.select_target(_, (7, 9)),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BarLine(".|:", site="before"),
            abjad.BarLine(":|.", site="after"),
        ],
        selector=trinton.select_leaves_by_index([0, -1]),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r'\tweak text " ×5 " \startMeasureSpanner', site="absolute_before"
            ),
            abjad.LilyPondLiteral(r"\stopMeasureSpanner", site="absolute_after"),
        ],
        selector=trinton.select_leaves_by_index([0, -1]),
        direction=abjad.UP,
    ),
    voice=score["Global Context"],
)


# beautification

trinton.remove_redundant_time_signatures(score=score)

# breaking

for measure in [1, 3, 5, 7, 8]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (measure,)),
        trinton.attachment_command(
            attachments=[abjad.LilyPondLiteral(r"\noBreak", site="absolute_after")],
            selector=trinton.select_leaves_by_index([0]),
        ),
        voice=score["Global Context"],
    )

for measure in [2, 4, 6]:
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

for measure in [9]:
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
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (0 29 24 26 23 25 21 25 26)))",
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
                r"- \tweak padding #14",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
        direction=abjad.UP,
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (3,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (6 20 18 26 22 22 36 23 28)))",
                site="absolute_before",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (3,)),
    trinton.attachment_command(
        attachments=[
            abjad.bundle(
                abjad.Markup(r"\markup { S }"),
                r"- \tweak transparent ##t",
                r"- \tweak padding #12.5",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
        direction=abjad.UP,
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (5,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (0 30 30 30 30 30 30)))",
                site="absolute_before",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (5,)),
    trinton.attachment_command(
        attachments=[
            abjad.bundle(
                abjad.Markup(r"\markup { S }"),
                r"- \tweak transparent ##t",
                r"- \tweak padding #18",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
        direction=abjad.UP,
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (7,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (1 17 22 18 30 29 26 28 30)))",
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
            abjad.bundle(
                abjad.Markup(r"\markup { S }"),
                r"- \tweak transparent ##t",
                r"- \tweak padding #14",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
        direction=abjad.UP,
    ),
    voice=score["Global Context"],
)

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
    segment_path="/Users/trintonprater/scores/eschaton/eschaton/sections/03b",
    build_path="/Users/trintonprater/scores/eschaton/eschaton/build",
    segment_name="03b",
    # segment_name="03",
    includes=[
        "/Users/trintonprater/scores/eschaton/eschaton/build/section-stylesheet.ily",
        "/Users/trintonprater/abjad/abjad/scm/abjad.ily",
    ],
)
