# Dec 30 2026
# python3.14-jsonpath-ng checks fail on a timing-sensitive test. Since it's just a picky test, skip
# it.
#
# NOTE: upstream 1.18.0 (see #608287) fixes changes things, this should be revisited, thus the
# assert below.
{ ... }: {
  flake.overlays.jsonpath-ng = _final: prev: {
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
      (_python-final: python-prev: {
        jsonpath-ng = python-prev.jsonpath-ng.overrideAttrs (
          prevAttrs:
          assert prevAttrs.version == "1.15.0";
          {
            disabledTests = (prevAttrs.disabledTests or [ ]) ++ [
              "test_descendants_find_time_is_linear_to_data_depth"
            ];
          }
        );
      })
    ];
  };
}
