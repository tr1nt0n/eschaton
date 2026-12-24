import abjad
from abjadext import rmakers
import baca
import evans
import trinton
import fractions
import itertools
from eschaton import library
from eschaton import rhythm
from eschaton import meter
from eschaton import pitch

# score

score = library.eschaton_score([(1, 8) for _ in range(52)])

# form annotations

# contrabass + cello: bowing on side of bridge always "fff"
# guitar + harp: muted rasg. + bisbig.
# vibraphone: bowing F3 CLT
# crotales: bowing B4 CLT
# bass clarinet: teeth on reed super high
# oboe: double harmonics
# bass flute: C#2

#!!! every measure grouping begins with a balzando or something similar !!!
# 1 - 21:
# attach intensities of undulation to a metrically defined homorhythm
# High intensity contrabass, cello, vibes and crotales: short, fast bows. Low intensity contrabass, cello, vibes and crotales: long, slow bows
# High intensity woodwinds: *3 tremolo spanner. Low intensity woodwinds: no tremolo
# High intensity guitar and harp: bisbig. + rasg. at tremolo. Low intensity guitar and harp: bisbig. + rasg. at eighth note speed

# 22 - 26:
# still homorhythm, but slightly more rhythmically active

# 27 - 35:
# S-H-A, don't forget with flute arpeggii which are joined by vibraphone arpeggii halfway through

# 36 - 52:
# transition from homorhythmic undulations to polyrhythmic undulations by accumulating different metric fuse patterns


# meter

for voice_name in [
    # "contrabass voice",
    # "cello voice",
    # "guitar voice",
    # "harp voice",
    # "percussion 2 voice",
    # "percussion 1 voice",
    "bassclarinet voice",
    "oboe voice",
    # "altoflute voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 21)),
        evans.RhythmHandler(meter.write_meter(index=2, attack_limit=5)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((100,)),
    )

for voice_name in [
    "contrabass voice",
    "cello voice",
    # "guitar voice",
    # "harp voice",
    "percussion 2 voice",
    "percussion 1 voice",
    "bassclarinet voice",
    "oboe voice",
    # "altoflute voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (22, 26)),
        evans.RhythmHandler(meter.write_meter(index=1, attack_limit=3)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((100,)),
    )

for voice_name in ["contrabass voice", "cello voice", "viola voice", "violin voice"]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (27, 35)),
        evans.RhythmHandler(meter.write_meter(index=1, attack_limit=1)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((100,)),
    )

trinton.make_music(
    lambda _: trinton.select_target(_, (27, 35)),
    evans.RhythmHandler(meter.write_meter(index=2, attack_limit=5)),
    voice=score["bassclarinet voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((100,)),
)

for voice_name in [
    # "contrabass voice",
    # "cello voice",
    # "guitar voice",
    # "harp voice",
    # "percussion 2 voice",
    # "percussion 1 voice",
    "bassclarinet voice",
    "oboe voice",
    # "altoflute voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (36, 45)),
        evans.RhythmHandler(meter.write_meter(index=1, attack_limit=2)),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((6, 4)),
    )

# contrabass meter

trinton.make_music(
    lambda _: trinton.select_target(_, (46, 52)),
    evans.RhythmHandler(meter.write_meter(index=1, attack_limit=1)),
    voice=score["contrabass voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((3, 1, 3)),
)

# cello meter

trinton.make_music(
    lambda _: trinton.select_target(_, (46, 52)),
    evans.RhythmHandler(meter.write_meter(index=1, attack_limit=1)),
    voice=score["cello voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((4, 1, 2)),
)

# harp meter

# trinton.make_music(
#     lambda _: trinton.select_target(_, (46, 52)),
#     evans.RhythmHandler(meter.write_meter(index=1, attack_limit=1)),
#     voice=score["harp voice"],
#     preprocessor=trinton.fuse_eighths_preprocessor((1, 2, 4)),
# )

# guitar meter

# trinton.make_music(
#     lambda _: trinton.select_target(_, (46, 52)),
#     evans.RhythmHandler(meter.write_meter(index=1, attack_limit=1)),
#     voice=score["guitar voice"],
#     preprocessor=trinton.fuse_eighths_preprocessor((1, 2, 3, 1)),
# )

# percussion 2 meter

trinton.make_music(
    lambda _: trinton.select_target(_, (46, 52)),
    evans.RhythmHandler(meter.write_meter(index=1, attack_limit=1)),
    voice=score["percussion 2 voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((1, 1, 5)),
)

# percussion 1 meter

trinton.make_music(
    lambda _: trinton.select_target(_, (46, 52)),
    evans.RhythmHandler(meter.write_meter(index=1, attack_limit=1)),
    voice=score["percussion 1 voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((5, 1, 1)),
)

# clarinet meter

trinton.make_music(
    lambda _: trinton.select_target(_, (46, 52)),
    evans.RhythmHandler(meter.write_meter(index=1, attack_limit=1)),
    voice=score["bassclarinet voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((2, 1, 4)),
)

# oboe meter

trinton.make_music(
    lambda _: trinton.select_target(_, (46, 52)),
    evans.RhythmHandler(meter.write_meter(index=1, attack_limit=1)),
    voice=score["oboe voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((1, 1, 2, 3)),
)

# flute meter

# trinton.make_music(
#     lambda _: trinton.select_target(_, (46, 52)),
#     evans.RhythmHandler(meter.write_meter(index=1, attack_limit=1)),
#     voice=score["altoflute voice"],
#     preprocessor=trinton.fuse_eighths_preprocessor((7,)),
# )

# rhythm

for voice_name in [
    "contrabass voice",
    "cello voice",
    # "guitar voice",
    # "harp voice",
    "percussion 2 voice",
    "percussion 1 voice",
    "bassclarinet voice",
    "oboe voice",
    # "altoflute voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (22, 26)),
        trinton.replace_with_rhythm_selection(
            rhythmhandler=evans.RhythmHandler(evans.tuplet([(1, 1, 1)])),
            selector=trinton.select_leaves_by_index([-1], pitched=True, grace=False),
            preprolated=True,
        ),
        voice=score[voice_name],
    )

# bows rhythm

for voice_name in [
    "contrabass voice",
    "cello voice",
    "percussion 2 voice",
    "percussion 1 voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (1, 21)),
        evans.RhythmHandler(
            trinton.handwrite_nested_tuplets(
                tuplet_ratios=[
                    (1, 1),
                    (4, 3, 2),
                    (2, 2, 2, 3),
                    (1, 1, 1, 1),
                    (1, 1, 2),
                ],
                preprocessor=trinton.fuse_sixteenths_preprocessor((8, 9, 9, 8, 8)),
                nested_ratios=[
                    (1, 1, 1),
                    (1, 1),
                    (1, 1, 1),
                    (1, 1, 1, 1),
                    (1, 1, 1, 1, 1),
                    (1, 1, 1),
                    (1, 1),
                    (1, 1, 1),
                ],
                triple_nested_ratios=None,
                nested_vectors=[8, 9, 10, 11, 12, 13, 14, 15],
                nested_period=16,
                triple_nested_vectors=None,
                triple_nested_period=None,
                extract_trivial_tuplets=True,
                nested_selector=None,
                triple_nested_selector=None,
            )
        ),
        voice=score[voice_name],
        preprocessor=trinton.fuse_sixteenths_preprocessor((8, 9, 9, 8, 8)),
    )

# tremolos rhythm

for voice_name in [
    # "altoflute voice",
    "oboe voice",
    # "bassclarinet voice",
    # "guitar voice",
    # "harp voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (22, 26)),
        rhythm.rhythm_3(
            instrument="strings",
            fuse_partitions=[2, 2, 1],
            selector=trinton.leaves(grace=False),
        ),
        voice=score[voice_name],
    )

# flute rhythm

trinton.make_music(
    lambda _: trinton.select_target(_, (30, 35)),
    evans.RhythmHandler(evans.talea([1], 64, extra_counts=[25], treat_tuplets=False)),
    rmakers.duration_bracket,
    library.bracket_grace_command(),
    voice=score["altoflute voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((100,)),
    beam_meter=True,
)

# percussion 2 rhythm

trinton.make_music(
    lambda _: trinton.select_target(_, (33, 35)),
    evans.RhythmHandler(evans.talea([1], 64, extra_counts=[12], treat_tuplets=False)),
    rmakers.duration_bracket,
    # evans.PitchHandler(
    #     [
    #         "b'",
    #         "b''",
    #         "fs'''",
    #         "b'''",
    #         "ds''''",
    #         "fs''''",
    #         "aqs''''",
    #         "b''''",
    #         "cs'''''",
    #         "b''''",
    #         "aqs''''",
    #         "fs''''",
    #         "ds''''",
    #         "b'''",
    #         "fs'''",
    #         "b''",
    #     ]
    # ),
    # trinton.change_notehead_command(
    #     notehead="harmonic",
    #     selector=trinton.pitched_selector(
    #         pitches=[
    #             "b''",
    #             "fs'''",
    #             "b'''",
    #             "ds''''",
    #             "fs''''",
    #             "aqs''''",
    #             "b''''",
    #             "cs'''''",
    #         ],
    #         octave_specific=True,
    #     ),
    # ),
    library.bracket_grace_command(),
    voice=score["percussion 2 voice"],
    preprocessor=trinton.fuse_eighths_preprocessor((100,)),
    beam_meter=True,
)

# interlocking rhythms

# for voice_name in [
#     "oboe voice",
# ]:
#     trinton.make_music(
#         lambda _: trinton.select_target(_, (36, 45)),
#         rhythm.rhythm_3(
#             instrument="strings",
#             fuse_partitions=[2, 2, 1],
#             selector=trinton.leaves(grace=False),
#         ),
#         voice=score[voice_name],
#     )

for voice_name in [
    "bassclarinet voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (36, 45)),
        rhythm.rhythm_3(
            instrument="strings",
            fuse_partitions=[1, 2, 2],
            selector=trinton.leaves(grace=False),
        ),
        voice=score[voice_name],
    )

for voice_name in ["percussion 1 voice", "percussion 2 voice"]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (36, 45)),
        evans.RhythmHandler(
            trinton.handwrite_nested_tuplets(
                tuplet_ratios=[(1, 1, 1, 1, 2, 2), (2, 2, 3, 3), (1,)],
                preprocessor=trinton.fuse_eighths_preprocessor((3, 5, 2)),
                nested_ratios=None,
                triple_nested_ratios=None,
                nested_vectors=None,
                nested_period=None,
                triple_nested_vectors=None,
                triple_nested_period=None,
                extract_trivial_tuplets=True,
                nested_selector=None,
                triple_nested_selector=None,
            )
        ),
        voice=score[voice_name],
        preprocessor=trinton.fuse_eighths_preprocessor((3, 5, 2)),
    )

for voice_name in ["contrabass voice", "cello voice"]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (36, 45)),
        evans.RhythmHandler(
            trinton.handwrite_nested_tuplets(
                tuplet_ratios=[
                    (2, 1, 1, 2),
                    (1, 1),
                ],
                preprocessor=trinton.fuse_quarters_preprocessor((3, 2)),
                nested_ratios=[(2, 2, 1), (1, 1, 2, 2)],
                triple_nested_ratios=None,
                nested_vectors=[3, 4],
                nested_period=6,
                triple_nested_vectors=None,
                triple_nested_period=None,
                extract_trivial_tuplets=True,
                nested_selector=None,
                triple_nested_selector=None,
            )
        ),
        voice=score[voice_name],
        preprocessor=trinton.fuse_quarters_preprocessor((3, 2)),
    )

# rewrite time signatures

trinton.change_time_signatures(
    score=score,
    global_context="Global Context",
    measure_range=(1, 52),
    replacement_signatures=[
        (4, 8),
        (9, 16),
        (9, 16),
        (4, 8),
        (4, 8),
        (5, 8),
        (3, 8),
        (3, 8),
        (3, 8),
        (3, 8),
        (5, 8),
        (5, 8),
        (4, 8),
    ],
)

for voice_name in [
    "altoflute voice",
    "oboe voice",
    # "bassclarinet voice",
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
        lambda _: trinton.select_target(_, (2, 3)),
        trinton.rewrite_meter_command(boundary_depth=-2),
        voice=score[voice_name],
    )

for voice_name in [
    "bassclarinet voice",
    "violin voice",
    "viola voice",
    "cello voice",
    "contrabass voice",
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (7, 9)),
        trinton.rewrite_meter_command(boundary_depth=-1),
        voice=score[voice_name],
    )

for voice_name in [
    # "altoflute voice",
    # "oboe voice",
    # "bassclarinet voice",
    "percussion 1 voice",
    "percussion 2 voice",
    # "guitar voice",
    # "harp voice",
    "piano 1 voice",
    "piano 2 voice",
    "violin voice",
    "viola voice",
    "cello voice",
    "contrabass voice",
]:

    trinton.make_music(
        lambda _: trinton.select_target(_, (12, 13)),
        trinton.rewrite_meter_command(boundary_depth=-1),
        voice=score[voice_name],
    )

for voice_name in [
    "altoflute voice",
    "oboe voice",
    # "bassclarinet voice",
    # "percussion 1 voice",
    # "percussion 2 voice",
    "guitar voice",
    "harp voice",
    # "piano 1 voice",
    # "piano 2 voice",
    # "violin voice",
    # "viola voice",
    # "cello voice",
    # "contrabass voice",
]:

    trinton.make_music(
        lambda _: trinton.select_target(_, (10, 13)),
        trinton.rewrite_meter_command(boundary_depth=-1),
        voice=score[voice_name],
    )

library.rewrite_empty_measures(score=score)

# oboe rhythm

trinton.make_music(
    lambda _: trinton.select_target(_, (2, 5)),
    evans.RhythmHandler(
        evans.tuplet(rhythm.return_section_1_figures(accent=None, index=2, stage=1))
    ),
    trinton.treat_tuplets(),
    trinton.respell_tuplets_command(rewrite_brackets=False),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["oboe voice"],
    preprocessor=trinton.fuse_sixteenths_preprocessor((9, 5, 4, 4, 4, 8)),
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    evans.RhythmHandler(
        evans.tuplet(rhythm.return_section_1_figures(accent=None, index=38, stage=1))
    ),
    trinton.treat_tuplets(),
    trinton.respell_tuplets_command(rewrite_brackets=False),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["oboe voice"],
    preprocessor=trinton.fuse_sixteenths_preprocessor((12, 8, 4, 4, 6)),
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 11)),
    evans.RhythmHandler(
        evans.talea(
            [
                12,
                6,
                6,
                18,
                6,
                8,
                4,
                4,
            ],
            64,
        )
    ),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["oboe voice"],
)


trinton.make_music(
    lambda _: trinton.select_target(_, (13,)),
    evans.RhythmHandler(
        evans.talea(
            [
                2,
                2,
                4,
                9,
                3,
                6,
                3,
                3,
            ],
            64,
        )
    ),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["oboe voice"],
)

# bass clarinet rhythms

trinton.make_music(
    lambda _: trinton.select_target(_, (2, 5)),
    evans.RhythmHandler(
        evans.tuplet(rhythm.return_section_1_figures(accent=None, index=0, stage=1))
    ),
    trinton.treat_tuplets(),
    trinton.respell_tuplets_command(rewrite_brackets=False),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["bassclarinet voice"],
    preprocessor=trinton.fuse_sixteenths_preprocessor((9, 5, 4, 4, 4, 8)),
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    evans.RhythmHandler(
        evans.tuplet(rhythm.return_section_1_figures(accent=None, index=36, stage=1))
    ),
    trinton.treat_tuplets(),
    trinton.respell_tuplets_command(rewrite_brackets=False),
    trinton.rewrite_meter_command(boundary_depth=-1),
    voice=score["bassclarinet voice"],
    preprocessor=trinton.fuse_sixteenths_preprocessor((3, 3, 10, 8, 2, 8)),
)

# pitching

# flute pitching

# trinton.make_music(
#     lambda _: trinton.select_target(_, (1, 7)),
#     evans.PitchHandler(["cs'"]),
#     library.smorzando(
#         selector=trinton.select_logical_ties_by_index(
#             [0, 3, 4],
#             first=True,
#             pitched=True,
#             grace=False,
#         ),
#         angles=15,
#         padding=0,
#         direction=abjad.UP,
#     ),
#     library.smorzando(
#         selector=trinton.select_logical_ties_by_index(
#             [1, 2],
#             first=True,
#             pitched=True,
#             grace=False,
#         ),
#         angles=17,
#         padding=0,
#         direction=abjad.UP,
#     ),
#     library.smorzando(
#         selector=trinton.select_logical_ties_by_index(
#             [5],
#             first=True,
#             pitched=True,
#             grace=False,
#         ),
#         angles=20,
#         padding=0,
#         direction=abjad.UP,
#     ),
#     trinton.attachment_command(
#         attachments=[abjad.Dynamic("p")],
#         selector=trinton.select_leaves_by_index([0], pitched=True, grace=False),
#     ),
#     trinton.attachment_command(
#         attachments=[abjad.Articulation("tenuto")],
#         selector=trinton.logical_ties(first=True, pitched=True, grace=False),
#     ),
#     trinton.spanner_command(
#         strings=[
#             r"\tremolo-largo",
#             r"\tremolo-moderato",
#             r"\tremolo-largo",
#             r"\tremolo-stretto",
#             r"\tremolo-moderato",
#             r"\tremolo-largo",
#             r"\tremolo-moderato",
#             r"\tremolo-largo",
#         ],
#         selector=trinton.select_logical_ties_by_index(
#             [
#                 0,
#                 1,
#                 1,
#                 2,
#                 2,
#                 3,
#                 3,
#                 4,
#                 4,
#                 5,
#                 5,
#                 6,
#                 6,
#                 7,
#             ],
#             first=True,
#             pitched=True,
#         ),
#         style="solid-line-with-arrow",
#         padding=12.5,
#         right_padding=0,
#         direction=None,
#         full_string=True,
#         end_hook=False,
#         end_hook_right_padding=0,
#         command="One",
#         tweaks=[
#             r"- \tweak X-extent ##f",
#             r"- \tweak Y-extent ##f",
#             r"- \tweak Y-offset 0.5",
#         ],
#     ),
#     voice=score["altoflute voice"],
# )

trinton.make_music(
    lambda _: trinton.select_target(_, (7, 9)),
    evans.PitchHandler(
        [
            "a'",
            "a''",
            "e'''",
            "a'''",
            "cs''''",
            "e''''",
            "gqs''''",
            "a''''",
            "b''''",
            "a''''",
            "gqs''''",
            "e''''",
            "cs''''",
            "a'''",
            "e'''",
            "a''",
        ]
    ),
    trinton.change_notehead_command(
        notehead="harmonic",
        selector=trinton.pitched_selector(
            pitches=[
                "a''",
                "e'''",
                "a'''",
                "cs''''",
                "e''''",
                "gqs''''",
                "a''''",
                "b''''",
            ],
            octave_specific=True,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.patterned_leaf_index_selector([0, 15], 16, pitched=True),
    ),
    trinton.attachment_command(
        attachments=[abjad.StopSlur()],
        selector=trinton.select_leaves_by_index([-1], pitched=True),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [
                abjad.Dynamic("pp"),
                abjad.Dynamic("ff"),
            ]
        ),
        selector=trinton.patterned_leaf_index_selector([0, 8], 16, pitched=True),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [
                abjad.StartHairpin("<"),
                abjad.StartHairpin(">"),
            ]
        ),
        selector=trinton.patterned_leaf_index_selector(
            [0, 8], 16, pitched=True, exclude=[-1]
        ),
    ),
    # trinton.attachment_command(
    #     attachments=[
    #         abjad.Dynamic("pp")
    #     ],
    #     selector=trinton.select_leaves_by_index([-1], pitched=True)
    # ),
    voice=score["altoflute voice"],
)

# oboe pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    pitch.pitch_section_1_oboe_double_harmonics(
        selector=trinton.logical_ties(pitched=True, grace=False)
    ),
    # trinton.annotate_leaves_locally(
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [1, 5, 6, 12, 13, 17, 18, 27, 28, 30, 31, 34], grace=False
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index(
            [
                10,
                11,
                19,
                20,
                22,
                23,
                24,
                25,
            ],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_leaves_by_index(
            [1, 5, 6, 17, 18, 27, 28, 34, 36, 37], grace=False
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation("tenuto")],
        selector=trinton.select_leaves_by_index([0, 1, 6, 18, 28, 36], grace=False),
    ),
    trinton.change_notehead_command(
        notehead="harmonic", selector=trinton.pleaves(grace=False)
    ),
    library.attach_oboe_double_harmonic_markups(
        selector=trinton.leaves(grace=False),
        padding=11.25,
        right_padding=1.5,
        command="",
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic("pp")],
        selector=trinton.select_logical_ties_by_index(
            [0], first=True, pitched=True, grace=False
        ),
    ),
    voice=score["oboe voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    pitch.pitch_section_1_oboe_double_harmonics(
        selector=trinton.logical_ties(pitched=True, grace=False)
    ),
    # trinton.annotate_leaves_locally(
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [0, 4, 6, 10, 11, 13, 14, 20, 21, 24, 25, 30], grace=False
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
        ],
        selector=trinton.select_leaves_by_index(
            [2, 3, 15, 16, 18, 19, 27, 28], grace=False
        ),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_leaves_by_index(
            [0, 7, 8, 13, 14, 15, 16, 23, 24, 30], grace=False
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation("tenuto")],
        selector=trinton.select_leaves_by_index([0, 8, 14, 16, 24], grace=False),
    ),
    trinton.change_notehead_command(
        notehead="harmonic", selector=trinton.pleaves(grace=False)
    ),
    library.attach_oboe_double_harmonic_markups(
        selector=trinton.leaves(grace=False),
        padding=11.25,
        right_padding=1.5,
        command="",
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic("pp")],
        selector=trinton.select_logical_ties_by_index(
            [0], first=True, pitched=True, grace=False
        ),
    ),
    voice=score["oboe voice"],
)

# bass clarinet pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    rhythm.bass_clarinet_staff_fingerings(
        selector=abjad.select.components,
        voice_label=1,
    ),
    voice=score["bassclarinet voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1,)),
    evans.PitchHandler(["d''''"]),
    trinton.duration_line(sustained=True, selector=trinton.pleaves(grace=False)),
    trinton.noteheads_only(selector=trinton.pleaves(grace=True)),
    voice=score["teeth voice 1"],
)

for measure in list(range(2, 6)):
    trinton.make_music(
        lambda _: trinton.select_target(_, (measure,)),
        evans.PitchHandler(["d''''"]),
        trinton.duration_line(sustained=True, selector=trinton.pleaves(grace=False)),
        trinton.noteheads_only(selector=trinton.pleaves(grace=True)),
        trinton.linear_attachment_command(
            attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
            selector=trinton.select_leaves_by_index([0, -1], pitched=True),
            direction=abjad.UP,
        ),
        voice=score["teeth voice 1"],
    )

trinton.make_music(
    lambda _: trinton.select_target(_, (6,)),
    evans.PitchHandler(["d''''"]),
    trinton.duration_line(
        sustained=True,
        selector=trinton.select_leaves_by_index([0, 1], pitched=True, grace=False),
    ),
    trinton.duration_line(
        sustained=True, selector=trinton.pleaves(exclude=[0, 1], grace=False)
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_leaves_by_index([0, 2, 3, 6], pitched=True),
        direction=abjad.UP,
    ),
    trinton.noteheads_only(selector=trinton.pleaves(grace=True)),
    voice=score["teeth voice 1"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    trinton.change_notehead_command(
        notehead="highest", selector=trinton.pleaves(grace=False)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.leaves(grace=False)
    #     selector=trinton.logical_ties(first=True, pitched=True, grace=False)
    # ),
    trinton.attachment_command(
        attachments=[abjad.Articulation("tenuto")],
        selector=trinton.select_logical_ties_by_index(
            [0, 1, 6, 16, 26, 31, 33], first=True, pitched=True, grace=False
        ),
        direction=abjad.UP,
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [1, 5, 6, 11, 12, 16, 17, 27, 28, 30, 31, 33, 34, 35, 36, 38], grace=False
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
        ],
        selector=trinton.select_leaves_by_index(
            [10, 18, 19, 22, 23, 24, 25], grace=False
        ),
    ),
    trinton.manual_beam_positions(
        positions=(-8, -8),
        selector=trinton.select_logical_ties_by_index(
            [31, 32], first=True, pitched=True, grace=False
        ),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"Teeth on reed",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=12,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([0, -1], pitched=True),
        right_padding=2,
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic("pp")],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    library.bass_clarinet_teeth_staff(reversion_clef="treble", reset=False),
    library.bass_clarinet_teeth_glissandi(
        selector=trinton.leaves(grace=False),
        index=36,
        peak_multipliers=[1, 4, 6, 8, 4, 1, 1],
    ),
    voice=score["teeth voice 1"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    evans.PitchHandler(
        pitch.return_material_5_pitches(index=0, guitar=True, harp=False)
    ),
    trinton.octavation(octave=-1, selector=trinton.pleaves()),
    # trinton.annotate_leaves_locally(
    #     selector=trinton.logical_ties(first=True, pitched=True, grace=False),
    #     direction=abjad.DOWN
    # ),
    trinton.duration_line(selector=trinton.logical_ties()),
    voice=score["fingering voice 1"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (7, 9)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                [
                    r"\revert Staff.BarLine.bar-extent" r"\revert Staff.Clef.stencil",
                    r"\revert Glissando.bound-details.left.padding",
                    r"\revert Glissando.bound-details.right.padding",
                    r"\revert Staff.StaffSymbol.line-positions",
                    r"\staff-line-count 5",
                ],
                site="before",
            ),
            abjad.LilyPondLiteral(
                [
                    r"\revert Staff.BarLine.bar-extent",
                ],
                site="absolute_after",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
    ),
    trinton.aftergrace_command(
        slash=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    evans.PitchHandler(["bqs,,", "asqs,,"]),
    library.transposition(
        instrument="bass clarinet", selector=trinton.logical_ties(pitched=True)
    ),
    # trinton.attachment_command(
    #     attachments=[
    #         abjad.Clef("bass")
    #     ],
    #     selector=trinton.select_leaves_by_index([0], pitched=True)
    # ),
    trinton.continuous_glissando(
        zero_padding=True, selector=trinton.logical_ties(pitched=True)
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_leaves_by_index([-2, -1], pitched=True),
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic("p")],
        selector=trinton.select_leaves_by_index([0], pitched=True, grace=False),
    ),
    voice=score["bassclarinet voice"],
    beam_meter=True,
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    rhythm.bass_clarinet_staff_fingerings(
        selector=abjad.select.components,
        voice_label=2,
    ),
    voice=score["bassclarinet voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    evans.PitchHandler(["d''''"]),
    trinton.duration_line(
        sustained=True,
        selector=trinton.select_leaves_by_index([0, 1, 2, 3, 4], grace=False),
    ),
    trinton.duration_line(
        sustained=True,
        selector=trinton.select_leaves_by_index([5, 6, 7, 8, 9], grace=False),
    ),
    trinton.duration_line(
        sustained=True,
        selector=trinton.select_leaves_by_index([10, 11, 12, 13, 14], grace=False),
    ),
    trinton.duration_line(
        sustained=True,
        selector=trinton.select_leaves_by_index([15, 16, 17, 18, 19, 20], grace=False),
    ),
    trinton.duration_line(
        sustained=True,
        selector=trinton.select_leaves_by_index([21, 22, 23, 24, 25, 26], grace=False),
    ),
    trinton.duration_line(
        sustained=True,
        selector=trinton.select_leaves_by_index([27, 28, 29, 30], grace=False),
    ),
    trinton.duration_line(
        sustained=True, selector=trinton.select_leaves_by_index([31, 32], grace=False)
    ),
    # trinton.annotate_leaves_locally(
    #     selector=trinton.leaves(grace=False)
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartSlur(), abjad.StopSlur()]),
        selector=trinton.select_leaves_by_index(
            [0, 5, 6, 11, 12, 17, 18, 24, 25, 31, 32, 36, 37, 39], pitched=True
        ),
        direction=abjad.UP,
    ),
    trinton.noteheads_only(selector=trinton.pleaves(grace=True)),
    trinton.change_notehead_command(
        notehead="highest", selector=trinton.pleaves(grace=False)
    ),
    trinton.attachment_command(
        attachments=[abjad.Articulation("tenuto")],
        selector=trinton.select_leaves_by_index(
            [0, 5, 10, 15, 21, 27, 31], grace=False
        ),
        direction=abjad.UP,
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [0, 9, 10, 14, 15, 17, 18, 26, 27, 29, 30, 32], grace=False
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index(
            [
                4,
                5,
            ],
            grace=False,
        ),
    ),
    trinton.manual_beam_positions(
        positions=(-11, -11),
        selector=trinton.select_leaves_by_index([0, 9], grace=False),
    ),
    trinton.manual_beam_positions(
        positions=(-11, -11),
        selector=trinton.select_leaves_by_index(
            [
                18,
                26,
            ],
            grace=False,
        ),
    ),
    trinton.manual_beam_positions(
        positions=(-9, -9),
        selector=trinton.select_leaves_by_index([30, 32], grace=False),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"Teeth on reed",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=12,
        style="dashed-line-with-hook",
        selector=trinton.select_leaves_by_index([0, -1], pitched=True),
        right_padding=2,
    ),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Staff.DynamicLineSpanner.staff-padding = 14",
                site="before",
            ),
            abjad.Dynamic("pp"),
        ],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    library.bass_clarinet_teeth_staff(reversion_clef="treble", reset=False),
    library.bass_clarinet_teeth_glissandi(
        selector=trinton.leaves(grace=False),
        index=36,
        peak_multipliers=[3, 3, 3, 3, 3, 3, 1],
    ),
    voice=score["teeth voice 2"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    evans.PitchHandler(
        pitch.return_material_5_pitches(index=36, guitar=True, harp=False)
    ),
    trinton.octavation(octave=-1, selector=trinton.pleaves()),
    trinton.duration_line(selector=trinton.logical_ties()),
    voice=score["fingering voice 2"],
)

# percussion 1 pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    evans.PitchHandler(
        [
            "c'''",
            "d''",
            "c'''",
            "f''",
            "c'''",
            "f''",
            "c'''",
            "f''",
            "c'''",
            "f''",
            "c'''",
            "f''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "f''",
            "c'''",
            "d''",
            "c'''",
            "d''",
            "c'''",
            "f''",
            "c'''",
            "f''",
        ]
    ),
    rhythm.harmonic_glissando_ricochet(
        selector=abjad.select.components,
        ricochet_selector=trinton.select_logical_ties_by_index(
            [0, 33], pitched=True, grace=False
        ),
        voice_label=4,
    ),
    voice=score["percussion 1 voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 27, 28, 32, 33, 35, 36, 37, 38, 40],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index(
            [
                15,
                16,
                18,
                19,
                22,
                23,
                30,
                31,
            ],
            grace=False,
        ),
    ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\override Voice.NoteHead.no-ledgers = ##t", site="before"
            )
        ],
        selector=trinton.select_logical_ties_by_index(
            [35], first=True, pitched=True, grace=False
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic('"pp"')],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"w/ bow, CLT",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=1,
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
                            b'64
                        }}
                        \layout {{
                          ragged-right = ##t
                          indent = 0\cm
                        }}
                      }}
                    \fontsize #10
                    \override #'(font-name . "ekmelos")
                    \raise #-1.5
                    {{
                        \char ##xeb72
                    }}
                }}"""
            )
        ],
        selector=trinton.select_leaves_by_index([0]),
        direction=abjad.DOWN,
    ),
    voice=score["ricochet 4 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 8)),
    library.bow_contact_staff(
        selector=trinton.select_leaves_by_index([0, -2, -1]),
        reset=None,
        reversion_line_count=5,
    ),
    voice=score["percussion 1 voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    evans.PitchHandler(
        [
            "c'''",
            "g''",
            "c'''",
            "g''",
            "c'''",
            "e''",
            "c'''",
            "g''",
            "c'''",
            "g''",
            "c'''",
            "b'",
            "c'''",
            "a''",
        ]
    ),
    rhythm.harmonic_glissando_ricochet(
        selector=abjad.select.components,
        ricochet_selector=trinton.select_logical_ties_by_index(
            [0, 4, 6, 8, 10, 11, 12, 13], pitched=True, grace=False
        ),
        voice_label=6,
    ),
    voice=score["percussion 1 voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 11)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [0, 3, 4, 5, 6, 7, 8, 9],
            grace=False,
        ),
    ),
    # trinton.linear_attachment_command(
    #     attachments=[
    #         abjad.BeamCount(left=2, right=1),
    #         abjad.BeamCount(left=1, right=2),
    #         abjad.BeamCount(left=2, right=1),
    #         abjad.BeamCount(left=1, right=3),
    #         abjad.BeamCount(left=3, right=1),
    #         abjad.BeamCount(left=1, right=3),
    #         abjad.BeamCount(left=2, right=1),
    #         abjad.BeamCount(left=1, right=2),
    #     ],
    #     selector=trinton.select_leaves_by_index(
    #         [
    #             15,
    #             16,
    #             18,
    #             19,
    #             22,
    #             23,
    #             30,
    #             31,
    #         ],
    #         grace=False,
    #     ),
    # ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.attachment_command(
        attachments=[abjad.Dynamic('"pp"')],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    voice=score["ricochet 6 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (12, 13)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [3, 4],
            grace=False,
        ),
    ),
    # trinton.linear_attachment_command(
    #     attachments=[
    #         abjad.BeamCount(left=2, right=1),
    #         abjad.BeamCount(left=1, right=2),
    #         abjad.BeamCount(left=2, right=1),
    #         abjad.BeamCount(left=1, right=3),
    #         abjad.BeamCount(left=3, right=1),
    #         abjad.BeamCount(left=1, right=3),
    #         abjad.BeamCount(left=2, right=1),
    #         abjad.BeamCount(left=1, right=2),
    #     ],
    #     selector=trinton.select_leaves_by_index(
    #         [
    #             15,
    #             16,
    #             18,
    #             19,
    #             22,
    #             23,
    #             30,
    #             31,
    #         ],
    #         grace=False,
    #     ),
    # ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    voice=score["ricochet 6 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"w/ bow, CLT",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=1,
    ),
    voice=score["ricochet 6 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    library.bow_contact_staff(
        selector=trinton.select_leaves_by_index([0]),
        reset=False,
        reversion_line_count=5,
    ),
    voice=score["percussion 1 voice"],
)

# percussion 2 pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    evans.PitchHandler(
        [
            "c'''",
            "d''",
            "c'''",
            "f''",
            "c'''",
            "f''",
            "c'''",
            "f''",
            "c'''",
            "f''",
            "c'''",
            "f''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "f''",
            "c'''",
            "d''",
            "c'''",
            "d''",
            "c'''",
            "f''",
            "c'''",
            "f''",
        ]
    ),
    rhythm.harmonic_glissando_ricochet(
        selector=abjad.select.components,
        ricochet_selector=trinton.select_logical_ties_by_index(
            [0, 33], pitched=True, grace=False
        ),
        voice_label=3,
    ),
    voice=score["percussion 2 voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 27, 28, 32, 33, 35, 36, 37, 38, 40],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index(
            [
                15,
                16,
                18,
                19,
                22,
                23,
                30,
                31,
            ],
            grace=False,
        ),
    ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\override Voice.NoteHead.no-ledgers = ##t", site="before"
            )
        ],
        selector=trinton.select_logical_ties_by_index(
            [35], first=True, pitched=True, grace=False
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic('"pp"')],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"w/ bow, CLT",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=1,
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
                            f64
                        }}
                        \layout {{
                          ragged-right = ##t
                          indent = 0\cm
                        }}
                      }}
                    \fontsize #10
                    \override #'(font-name . "ekmelos")
                    \raise #-6.5
                    {{
                        \char ##xeb72
                    }}
                }}"""
            )
        ],
        selector=trinton.select_leaves_by_index([0]),
        direction=abjad.DOWN,
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.StartPianoPedal(), abjad.StopPianoPedal()],
        selector=trinton.select_leaves_by_index([0, -1], pitched=True),
    ),
    voice=score["ricochet 3 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 8)),
    library.bow_contact_staff(
        selector=trinton.select_leaves_by_index([0, -2, -1]),
        reset=None,
        reversion_line_count=5,
    ),
    voice=score["percussion 2 voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (9,)),
    evans.PitchHandler(
        [
            "ef'",
            "b'",
            "a''",
            "ef'''",
            "b''",
            "a''",
            "ef''",
            "b'",
            "a'",
        ]
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [
                abjad.Dynamic("ff"),
                abjad.Dynamic("pp"),
            ]
        ),
        selector=trinton.patterned_leaf_index_selector([0, 3], 9, pitched=True),
    ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle(
            [
                abjad.StartHairpin(">"),
                abjad.StartHairpin("<"),
            ]
        ),
        selector=trinton.patterned_leaf_index_selector(
            [0, 3], 9, pitched=True, exclude=[-6, -5, -4, -3, -2, -1]
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.StartHairpin("<"), abjad.Dynamic("ff")],
        selector=trinton.select_leaves_by_index([-6, -1], pitched=True),
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.StartSlur(), abjad.StopSlur()],
        selector=trinton.select_leaves_by_index([0, -1], pitched=True),
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.StartPianoPedal(), abjad.StopPianoPedal()],
        selector=trinton.select_leaves_by_index([0, -1], pitched=True),
    ),
    trinton.attachment_command(
        attachments=[
            trinton.boxed_markup(
                string=r"w/ soft yarn mallets",
                column="\center-column",
                font_name="Bodoni72 Book Italic",
                fontsize=0,
                string_only=False,
            ),
        ],
        selector=trinton.select_leaves_by_index([0], pitched=True),
        direction=abjad.UP,
    ),
    voice=score["percussion 2 voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    evans.PitchHandler(
        [
            "c'''",
            "g''",
            "c'''",
            "g''",
            "c'''",
            "e''",
            "c'''",
            "g''",
            "c'''",
            "g''",
            "c'''",
            "b'",
            "e''",
            "b'",
        ]
    ),
    rhythm.harmonic_glissando_ricochet(
        selector=abjad.select.components,
        ricochet_selector=trinton.select_logical_ties_by_index(
            [0, 4, 6, 8, 10, 11, 12, 13], pitched=True, grace=False
        ),
        voice_label=5,
    ),
    voice=score["percussion 2 voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 11)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [0, 3, 4, 5, 6, 7, 8, 9],
            grace=False,
        ),
    ),
    # trinton.linear_attachment_command(
    #     attachments=[
    #         abjad.BeamCount(left=2, right=1),
    #         abjad.BeamCount(left=1, right=2),
    #         abjad.BeamCount(left=2, right=1),
    #         abjad.BeamCount(left=1, right=3),
    #         abjad.BeamCount(left=3, right=1),
    #         abjad.BeamCount(left=1, right=3),
    #         abjad.BeamCount(left=2, right=1),
    #         abjad.BeamCount(left=1, right=2),
    #     ],
    #     selector=trinton.select_leaves_by_index(
    #         [
    #             15,
    #             16,
    #             18,
    #             19,
    #             22,
    #             23,
    #             30,
    #             31,
    #         ],
    #         grace=False,
    #     ),
    # ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.attachment_command(
        attachments=[abjad.Dynamic('"pp"')],
        selector=trinton.select_leaves_by_index([0], pitched=True),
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
                            f64
                        }}
                        \layout {{
                          ragged-right = ##t
                          indent = 0\cm
                        }}
                      }}
                    \fontsize #10
                    \override #'(font-name . "ekmelos")
                    \raise #-6.5
                    {{
                        \char ##xeb72
                    }}
                }}"""
            )
        ],
        selector=trinton.select_leaves_by_index([0]),
        direction=abjad.DOWN,
    ),
    voice=score["ricochet 5 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (12, 13)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [1, 3],
            grace=False,
        ),
    ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    voice=score["ricochet 5 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"w/ bow, CLT",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=1,
    ),
    trinton.linear_attachment_command(
        attachments=[abjad.StartPianoPedal(), abjad.StopPianoPedal()],
        selector=trinton.select_leaves_by_index([0, -1], pitched=True),
    ),
    voice=score["ricochet 5 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    library.bow_contact_staff(
        selector=trinton.select_leaves_by_index([0]),
        reset=False,
        reversion_line_count=5,
    ),
    voice=score["percussion 2 voice"],
)

# violin pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (7, 9)),
    evans.PitchHandler(
        [["a'", "aqs'"]],
    ),
    # trinton.change_lines(
    #     lines=5,
    #     invisible_barlines=False,
    #     clef="treble",
    #     selector=trinton.select_leaves_by_index([0], pitched=True),
    # ),
    trinton.force_accidentals_command(
        selector=trinton.logical_ties(first=True, pitched=True, grace=False)
    ),
    library.stop_on_string(
        selector=trinton.select_logical_ties_by_index(
            [0], last=True, pitched=True, grace=False
        ),
        direction=abjad.UP,
    ),
    trinton.attachment_command(
        attachments=[
            # abjad.LilyPondLiteral(
            #     [
            #         r"\revert Staff.Clef.stencil",
            #         r"\once \override Staff.Clef.X-extent = ##f",
            #         r"\once \override Staff.Clef.extra-offset = #'(-5 . 0)",
            #     ],
            #     site="before",
            # ),
            abjad.Dynamic("f"),
        ],
        selector=trinton.select_leaves_by_index([0], pitched=True, grace=False),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="Senza vib.",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=6.75,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=2.5,
    ),
    voice=score["violin voice"],
)


# viola pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1,)),
    trinton.attachment_command(
        attachments=[abjad.Clef("alto")], selector=trinton.select_leaves_by_index([0])
    ),
    voice=score["viola voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (7, 9)),
    evans.PitchHandler([[9, fractions.Fraction(35, 4)]]),
    # trinton.change_lines(
    #     lines=5,
    #     invisible_barlines=False,
    #     clef="alto",
    #     selector=trinton.select_leaves_by_index([0], pitched=True),
    # ),
    trinton.force_accidentals_command(
        selector=trinton.logical_ties(first=True, pitched=True, grace=False)
    ),
    library.stop_on_string(
        selector=trinton.select_logical_ties_by_index(
            [0], last=True, pitched=True, grace=False
        ),
        direction=abjad.UP,
    ),
    trinton.attachment_command(
        attachments=[
            # abjad.LilyPondLiteral(
            #     [
            #         r"\revert Staff.Clef.stencil",
            #         r"\once \override Staff.Clef.X-extent = ##f",
            #         r"\once \override Staff.Clef.extra-offset = #'(-5 . 0)",
            #     ],
            #     site="before",
            # ),
            abjad.Dynamic("f"),
        ],
        selector=trinton.select_leaves_by_index([0], pitched=True, grace=False),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string="Senza vib.",
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=6,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=2.5,
    ),
    voice=score["viola voice"],
)

# cello pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (7, 9)),
    evans.PitchHandler([["c,", "a,"]]),
    library.stop_on_string(
        selector=trinton.select_logical_ties_by_index(
            [0], last=True, pitched=True, grace=False
        ),
        direction=abjad.DOWN,
    ),
    trinton.attachment_command(
        attachments=[abjad.Clef("bass")], selector=trinton.select_leaves_by_index([0])
    ),
    # trinton.change_lines(
    #     clef="bass",
    #     lines=5,
    #     invisible_barlines=False,
    # ),
    trinton.attachment_command(
        attachments=[
            # abjad.LilyPondLiteral(
            #     [
            #         r"\revert Staff.Clef.stencil",
            #         r"\once \override Staff.Clef.X-extent = ##f",
            #         r"\once \override Staff.Clef.extra-offset = #'(-2.5 . 0)",
            #     ],
            #     site="before",
            # ),
            abjad.Dynamic("fff"),
        ],
        selector=trinton.select_leaves_by_index([0], pitched=True, grace=False),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=[r"III + IV", "Senza vib."],
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=7.5,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=2,
    ),
    voice=score["cello voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    evans.PitchHandler(
        [
            "c'''",
            "g''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "a''",
            "c'''",
            "g''",
            "c'''",
            "g''",
            "c'''",
            "a''",
            "c'''",
            "a''",
        ]
    ),
    rhythm.harmonic_glissando_ricochet(
        selector=abjad.select.components,
        ricochet_selector=trinton.select_logical_ties_by_index(
            [0, 33], pitched=True, grace=False
        ),
        voice_label=2,
    ),
    voice=score["cello voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 27, 28, 32, 33, 35, 36, 37, 38, 40],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index(
            [
                15,
                16,
                18,
                19,
                22,
                23,
                30,
                31,
            ],
            grace=False,
        ),
    ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\override Voice.NoteHead.no-ledgers = ##t", site="before"
            )
        ],
        selector=trinton.select_logical_ties_by_index(
            [35], first=True, pitched=True, grace=False
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic('"fff"')],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"On the side of the bridge",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=1,
    ),
    voice=score["ricochet 2 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 7)),
    library.bow_contact_staff(
        selector=trinton.select_leaves_by_index([0, -2, -1], pitched=True),
        reset=None,
        reversion_line_count=5,
    ),
    voice=score["cello voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    evans.PitchHandler(
        [
            "c'''",
            "f''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "g''",
            "c'''",
            "e''",
            "c'''",
            "a''",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
        ]
    ),
    rhythm.harmonic_glissando_ricochet(
        selector=abjad.select.components,
        ricochet_selector=trinton.select_logical_ties_by_index(
            [0, 1, 3, 5, 10, 11, 12, 13], pitched=True, grace=False
        ),
        voice_label=7,
    ),
    voice=score["cello voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 11)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [2, 9],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index(
            [5, 6],
            grace=False,
        ),
    ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.attachment_command(
        attachments=[abjad.Dynamic('"fff"')],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    voice=score["ricochet 7 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (12, 13)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [2, 3],
            grace=False,
        ),
    ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    voice=score["ricochet 7 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"On the side of the bridge",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=1,
    ),
    voice=score["ricochet 7 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    library.bow_contact_staff(
        selector=trinton.select_leaves_by_index([0]),
        reset=False,
        reversion_line_count=5,
    ),
    voice=score["cello voice"],
)


# contrabass pitching

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    evans.PitchHandler(
        [
            "c'''",
            "g''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "b''",
            "c'''",
            "a''",
            "c'''",
            "g''",
            "c'''",
            "g''",
            "c'''",
            "a''",
            "c'''",
            "a''",
        ]
    ),
    rhythm.harmonic_glissando_ricochet(
        selector=abjad.select.components,
        ricochet_selector=trinton.select_logical_ties_by_index(
            [0, 33], pitched=True, grace=False
        ),
        voice_label=1,
    ),
    voice=score["contrabass voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 6)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 27, 28, 32, 33, 35, 36, 37, 38, 40],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=3, right=1),
            abjad.BeamCount(left=1, right=3),
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index(
            [
                15,
                16,
                18,
                19,
                22,
                23,
                30,
                31,
            ],
            grace=False,
        ),
    ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\override Voice.NoteHead.no-ledgers = ##t", site="before"
            )
        ],
        selector=trinton.select_logical_ties_by_index(
            [35], first=True, pitched=True, grace=False
        ),
    ),
    trinton.attachment_command(
        attachments=[abjad.Dynamic('"fff"')],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"On the side of the bridge",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=1,
    ),
    voice=score["ricochet 1 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (7, 9)),
    evans.PitchHandler([["e,", "b,"]]),
    library.stop_on_string(
        selector=trinton.select_logical_ties_by_index(
            [0], last=True, pitched=True, grace=False
        ),
        direction=abjad.DOWN,
    ),
    trinton.attachment_command(
        attachments=[abjad.Clef("bass")], selector=trinton.select_leaves_by_index([0])
    ),
    # trinton.change_lines(
    #     clef="bass",
    #     lines=5,
    #     invisible_barlines=False,
    # ),
    trinton.attachment_command(
        attachments=[
            # abjad.LilyPondLiteral(
            #     [
            #         r"\revert Staff.Clef.stencil",
            #         r"\once \override Staff.Clef.X-extent = ##f",
            #         r"\once \override Staff.Clef.extra-offset = #'(-2.5 . 0)",
            #     ],
            #     site="before",
            # ),
            abjad.Dynamic("fff"),
        ],
        selector=trinton.select_leaves_by_index([0], pitched=True, grace=False),
    ),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=[r"III + IV", "Senza vib."],
            column="\column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=8,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=2,
    ),
    voice=score["contrabass voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (1, 7)),
    library.bow_contact_staff(
        selector=trinton.select_leaves_by_index([0, -2, -1], pitched=True),
        reset=None,
        reversion_line_count=5,
    ),
    voice=score["contrabass voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    evans.PitchHandler(
        [
            "c'''",
            "f''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "a''",
            "c'''",
            "g''",
            "c'''",
            "e''",
            "c'''",
            "g''",
            "c'''",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
            "c'",
        ]
    ),
    rhythm.harmonic_glissando_ricochet(
        selector=abjad.select.components,
        ricochet_selector=trinton.select_logical_ties_by_index(
            [0, 1, 3, 5, 10, 11, 12, 13], pitched=True, grace=False
        ),
        voice_label=8,
    ),
    voice=score["contrabass voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 11)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.linear_attachment_command(
        attachments=itertools.cycle([abjad.StartBeam(), abjad.StopBeam()]),
        selector=trinton.select_leaves_by_index(
            [2, 9],
            grace=False,
        ),
    ),
    trinton.linear_attachment_command(
        attachments=[
            abjad.BeamCount(left=2, right=1),
            abjad.BeamCount(left=1, right=2),
        ],
        selector=trinton.select_leaves_by_index(
            [5, 6],
            grace=False,
        ),
    ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    trinton.attachment_command(
        attachments=[abjad.Dynamic('"fff"')],
        selector=trinton.select_leaves_by_index([0], pitched=True),
    ),
    voice=score["ricochet 8 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (12, 13)),
    trinton.aftergrace_command(
        invisible=True,
        selector=trinton.select_logical_ties_by_index([-1], pitched=True, grace=False),
    ),
    trinton.pitch_with_selector_command(
        pitch_list=["c'''"], selector=trinton.pleaves(grace=True)
    ),
    # trinton.annotate_leaves_locally(
    #     # selector=trinton.logical_ties(first=True, pitched=True),
    #     selector=trinton.leaves(grace=False),
    #     direction=abjad.DOWN,
    # ),
    trinton.continuous_glissando(zero_padding=True, selector=trinton.pleaves()),
    voice=score["ricochet 8 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    trinton.hooked_spanner_command(
        string=trinton.boxed_markup(
            string=r"On the side of the bridge",
            column="\center-column",
            font_name="Bodoni72 Book Italic",
            fontsize=0,
            string_only=True,
        ),
        full_string=True,
        padding=13,
        style="dashed-line-with-hook",
        selector=trinton.select_logical_ties_by_index(
            [0, -1], pitched=True, first=True
        ),
        right_padding=1,
    ),
    voice=score["ricochet 8 lower voice"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10, 13)),
    library.bow_contact_staff(
        selector=trinton.select_leaves_by_index([0]),
        reset=False,
        reversion_line_count=5,
    ),
    voice=score["contrabass voice"],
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

for measure in [1, 3, 5, 7, 10, 12]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (measure,)),
        trinton.attachment_command(
            attachments=[abjad.LilyPondLiteral(r"\noBreak", site="absolute_after")],
            selector=trinton.select_leaves_by_index([0]),
        ),
        voice=score["Global Context"],
    )

for measure in [
    2,
    4,
    6,
    8,
    9,
    11,
]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (measure,)),
        trinton.attachment_command(
            attachments=[abjad.LilyPondLiteral(r"\break", site="absolute_after")],
            selector=trinton.select_leaves_by_index([0]),
        ),
        voice=score["Global Context"],
    )

for measure in [8]:
    trinton.make_music(
        lambda _: trinton.select_target(_, (measure,)),
        trinton.attachment_command(
            attachments=[abjad.LilyPondLiteral(r"\noPageBreak", site="absolute_after")],
            selector=trinton.select_leaves_by_index([0]),
        ),
        voice=score["Global Context"],
    )

for measure in [9, 13]:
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
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (12 28 32 36 39 30)))",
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
    lambda _: trinton.select_target(_, (3,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (12 36 36 35 35 35)))",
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
    lambda _: trinton.select_target(_, (5,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (12 36 36 35 35 35)))",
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
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (0 12.5 19.5 15 18.5 21)))",
                site="absolute_before",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (9,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (0 14 26 25 12 14 16)))",
                site="absolute_before",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
    ),
    voice=score["Global Context"],
)


trinton.make_music(
    lambda _: trinton.select_target(_, (9,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\set Score.proportionalNotationDuration = #(ly:make-moment 1/100)",
                site="before",
            ),
            abjad.LilyPondLiteral(
                r"\set Score.proportionalNotationDuration = #(ly:make-moment 1/40)",
                site="absolute_after",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (12 36 36 35 35 35)))",
                site="absolute_before",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (10,)),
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
    lambda _: trinton.select_target(_, (12,)),
    trinton.attachment_command(
        attachments=[
            abjad.LilyPondLiteral(
                r"\once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((alignment-distances . (12 36 36 35 35 35)))",
                site="absolute_before",
            ),
        ],
        selector=trinton.select_leaves_by_index([0]),
        tag=abjad.Tag("+SCORE"),
    ),
    voice=score["Global Context"],
)

trinton.make_music(
    lambda _: trinton.select_target(_, (12,)),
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
    segment_path="/Users/trintonprater/scores/eschaton/eschaton/sections/03d",
    build_path="/Users/trintonprater/scores/eschaton/eschaton/build",
    segment_name="03d",
    # segment_name="03",
    includes=[
        "/Users/trintonprater/scores/eschaton/eschaton/build/section-stylesheet.ily",
        "/Users/trintonprater/abjad/abjad/scm/abjad.ily",
    ],
)
