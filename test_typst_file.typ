#{
  range(1, 5)
  .map(i => [Person #i])
  .enumerate()
  .join-custom(
    ((i, e), len) => {
      if (len == 2) {
        if (i == 0) {
          [#e and ]
        } else [#e]
      } else if (i == len - 2) {
        [#e, and ]
      } else if (i == len - 1) {
        [#e.]
      } else {
        [#e, ]
      }
    }
  )
}
