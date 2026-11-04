"""Strict standard-library JSON decoding shared by the coordinator and control jobs."""

import json


def _object(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f"duplicate JSON key: {key}")
        result[key] = value
    return result


def decode(text: str):
    return json.loads(
        text,
        object_pairs_hook=_object,
        parse_constant=lambda value: (_ for _ in ()).throw(
            ValueError(f"nonfinite JSON: {value}")
        ),
    )
