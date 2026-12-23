import R6Check69

/-!
# Round 6, leg 10, N4 half (builder C): the shared class certificate, Mathlib-free checker

For a prime power `q` (prime `p`), a certificate lists ALL classes `v` (`0 ≤ v < q`) of the classed box directions
(`p ∤ L`, `p ∤ N`, both signs), `v` strictly increasing, each with its members as codes
`m = ((L − 1)·32 + (N − 1))·2 + s` (`s = 1` for `n = −N`), strictly increasing. `certQ` checks every member
(`q ∣ L + n·v`), the count against all classed directions, and that the runs of the classes with two or more members
(of a mirror pair `v`, `q − v` the one with `2v ≤ q`; all at `q = 2`) are exactly builder D's `cls69` list for `q`
(indices into `primAll 32`, each run closed by `4095`). No proofs here.
-/

namespace F12S.R6.C69

def mL (m : Nat) : Nat := Nat.add (Nat.div m 64) 1
def mN (m : Nat) : Nat := Nat.add (Nat.mod (Nat.div m 2) 32) 1
def mS (m : Nat) : Nat := Nat.mod m 2

/-- index of `(L, N)` in `primAll 32` (4095 when `gcd(L, N) ≠ 1`) -/
def pidxTab : List (List Nat) := [
  [nat_lit 0, nat_lit 1, nat_lit 2, nat_lit 3, nat_lit 4, nat_lit 5, nat_lit 6, nat_lit 7, nat_lit 8, nat_lit 9, nat_lit 10, nat_lit 11, nat_lit 12, nat_lit 13, nat_lit 14, nat_lit 15, nat_lit 16, nat_lit 17, nat_lit 18, nat_lit 19, nat_lit 20, nat_lit 21, nat_lit 22, nat_lit 23, nat_lit 24, nat_lit 25, nat_lit 26, nat_lit 27, nat_lit 28, nat_lit 29, nat_lit 30, nat_lit 31],
  [nat_lit 32, nat_lit 4095, nat_lit 33, nat_lit 4095, nat_lit 34, nat_lit 4095, nat_lit 35, nat_lit 4095, nat_lit 36, nat_lit 4095, nat_lit 37, nat_lit 4095, nat_lit 38, nat_lit 4095, nat_lit 39, nat_lit 4095, nat_lit 40, nat_lit 4095, nat_lit 41, nat_lit 4095, nat_lit 42, nat_lit 4095, nat_lit 43, nat_lit 4095, nat_lit 44, nat_lit 4095, nat_lit 45, nat_lit 4095, nat_lit 46, nat_lit 4095, nat_lit 47, nat_lit 4095],
  [nat_lit 48, nat_lit 49, nat_lit 4095, nat_lit 50, nat_lit 51, nat_lit 4095, nat_lit 52, nat_lit 53, nat_lit 4095, nat_lit 54, nat_lit 55, nat_lit 4095, nat_lit 56, nat_lit 57, nat_lit 4095, nat_lit 58, nat_lit 59, nat_lit 4095, nat_lit 60, nat_lit 61, nat_lit 4095, nat_lit 62, nat_lit 63, nat_lit 4095, nat_lit 64, nat_lit 65, nat_lit 4095, nat_lit 66, nat_lit 67, nat_lit 4095, nat_lit 68, nat_lit 69],
  [nat_lit 70, nat_lit 4095, nat_lit 71, nat_lit 4095, nat_lit 72, nat_lit 4095, nat_lit 73, nat_lit 4095, nat_lit 74, nat_lit 4095, nat_lit 75, nat_lit 4095, nat_lit 76, nat_lit 4095, nat_lit 77, nat_lit 4095, nat_lit 78, nat_lit 4095, nat_lit 79, nat_lit 4095, nat_lit 80, nat_lit 4095, nat_lit 81, nat_lit 4095, nat_lit 82, nat_lit 4095, nat_lit 83, nat_lit 4095, nat_lit 84, nat_lit 4095, nat_lit 85, nat_lit 4095],
  [nat_lit 86, nat_lit 87, nat_lit 88, nat_lit 89, nat_lit 4095, nat_lit 90, nat_lit 91, nat_lit 92, nat_lit 93, nat_lit 4095, nat_lit 94, nat_lit 95, nat_lit 96, nat_lit 97, nat_lit 4095, nat_lit 98, nat_lit 99, nat_lit 100, nat_lit 101, nat_lit 4095, nat_lit 102, nat_lit 103, nat_lit 104, nat_lit 105, nat_lit 4095, nat_lit 106, nat_lit 107, nat_lit 108, nat_lit 109, nat_lit 4095, nat_lit 110, nat_lit 111],
  [nat_lit 112, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 113, nat_lit 4095, nat_lit 114, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 115, nat_lit 4095, nat_lit 116, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 117, nat_lit 4095, nat_lit 118, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 119, nat_lit 4095, nat_lit 120, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 121, nat_lit 4095, nat_lit 122, nat_lit 4095],
  [nat_lit 123, nat_lit 124, nat_lit 125, nat_lit 126, nat_lit 127, nat_lit 128, nat_lit 4095, nat_lit 129, nat_lit 130, nat_lit 131, nat_lit 132, nat_lit 133, nat_lit 134, nat_lit 4095, nat_lit 135, nat_lit 136, nat_lit 137, nat_lit 138, nat_lit 139, nat_lit 140, nat_lit 4095, nat_lit 141, nat_lit 142, nat_lit 143, nat_lit 144, nat_lit 145, nat_lit 146, nat_lit 4095, nat_lit 147, nat_lit 148, nat_lit 149, nat_lit 150],
  [nat_lit 151, nat_lit 4095, nat_lit 152, nat_lit 4095, nat_lit 153, nat_lit 4095, nat_lit 154, nat_lit 4095, nat_lit 155, nat_lit 4095, nat_lit 156, nat_lit 4095, nat_lit 157, nat_lit 4095, nat_lit 158, nat_lit 4095, nat_lit 159, nat_lit 4095, nat_lit 160, nat_lit 4095, nat_lit 161, nat_lit 4095, nat_lit 162, nat_lit 4095, nat_lit 163, nat_lit 4095, nat_lit 164, nat_lit 4095, nat_lit 165, nat_lit 4095, nat_lit 166, nat_lit 4095],
  [nat_lit 167, nat_lit 168, nat_lit 4095, nat_lit 169, nat_lit 170, nat_lit 4095, nat_lit 171, nat_lit 172, nat_lit 4095, nat_lit 173, nat_lit 174, nat_lit 4095, nat_lit 175, nat_lit 176, nat_lit 4095, nat_lit 177, nat_lit 178, nat_lit 4095, nat_lit 179, nat_lit 180, nat_lit 4095, nat_lit 181, nat_lit 182, nat_lit 4095, nat_lit 183, nat_lit 184, nat_lit 4095, nat_lit 185, nat_lit 186, nat_lit 4095, nat_lit 187, nat_lit 188],
  [nat_lit 189, nat_lit 4095, nat_lit 190, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 191, nat_lit 4095, nat_lit 192, nat_lit 4095, nat_lit 193, nat_lit 4095, nat_lit 194, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 195, nat_lit 4095, nat_lit 196, nat_lit 4095, nat_lit 197, nat_lit 4095, nat_lit 198, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 199, nat_lit 4095, nat_lit 200, nat_lit 4095, nat_lit 201, nat_lit 4095],
  [nat_lit 202, nat_lit 203, nat_lit 204, nat_lit 205, nat_lit 206, nat_lit 207, nat_lit 208, nat_lit 209, nat_lit 210, nat_lit 211, nat_lit 4095, nat_lit 212, nat_lit 213, nat_lit 214, nat_lit 215, nat_lit 216, nat_lit 217, nat_lit 218, nat_lit 219, nat_lit 220, nat_lit 221, nat_lit 4095, nat_lit 222, nat_lit 223, nat_lit 224, nat_lit 225, nat_lit 226, nat_lit 227, nat_lit 228, nat_lit 229, nat_lit 230, nat_lit 231],
  [nat_lit 232, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 233, nat_lit 4095, nat_lit 234, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 235, nat_lit 4095, nat_lit 236, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 237, nat_lit 4095, nat_lit 238, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 239, nat_lit 4095, nat_lit 240, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 241, nat_lit 4095, nat_lit 242, nat_lit 4095],
  [nat_lit 243, nat_lit 244, nat_lit 245, nat_lit 246, nat_lit 247, nat_lit 248, nat_lit 249, nat_lit 250, nat_lit 251, nat_lit 252, nat_lit 253, nat_lit 254, nat_lit 4095, nat_lit 255, nat_lit 256, nat_lit 257, nat_lit 258, nat_lit 259, nat_lit 260, nat_lit 261, nat_lit 262, nat_lit 263, nat_lit 264, nat_lit 265, nat_lit 266, nat_lit 4095, nat_lit 267, nat_lit 268, nat_lit 269, nat_lit 270, nat_lit 271, nat_lit 272],
  [nat_lit 273, nat_lit 4095, nat_lit 274, nat_lit 4095, nat_lit 275, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 276, nat_lit 4095, nat_lit 277, nat_lit 4095, nat_lit 278, nat_lit 4095, nat_lit 279, nat_lit 4095, nat_lit 280, nat_lit 4095, nat_lit 281, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 282, nat_lit 4095, nat_lit 283, nat_lit 4095, nat_lit 284, nat_lit 4095, nat_lit 285, nat_lit 4095, nat_lit 286, nat_lit 4095],
  [nat_lit 287, nat_lit 288, nat_lit 4095, nat_lit 289, nat_lit 4095, nat_lit 4095, nat_lit 290, nat_lit 291, nat_lit 4095, nat_lit 4095, nat_lit 292, nat_lit 4095, nat_lit 293, nat_lit 294, nat_lit 4095, nat_lit 295, nat_lit 296, nat_lit 4095, nat_lit 297, nat_lit 4095, nat_lit 4095, nat_lit 298, nat_lit 299, nat_lit 4095, nat_lit 4095, nat_lit 300, nat_lit 4095, nat_lit 301, nat_lit 302, nat_lit 4095, nat_lit 303, nat_lit 304],
  [nat_lit 305, nat_lit 4095, nat_lit 306, nat_lit 4095, nat_lit 307, nat_lit 4095, nat_lit 308, nat_lit 4095, nat_lit 309, nat_lit 4095, nat_lit 310, nat_lit 4095, nat_lit 311, nat_lit 4095, nat_lit 312, nat_lit 4095, nat_lit 313, nat_lit 4095, nat_lit 314, nat_lit 4095, nat_lit 315, nat_lit 4095, nat_lit 316, nat_lit 4095, nat_lit 317, nat_lit 4095, nat_lit 318, nat_lit 4095, nat_lit 319, nat_lit 4095, nat_lit 320, nat_lit 4095],
  [nat_lit 321, nat_lit 322, nat_lit 323, nat_lit 324, nat_lit 325, nat_lit 326, nat_lit 327, nat_lit 328, nat_lit 329, nat_lit 330, nat_lit 331, nat_lit 332, nat_lit 333, nat_lit 334, nat_lit 335, nat_lit 336, nat_lit 4095, nat_lit 337, nat_lit 338, nat_lit 339, nat_lit 340, nat_lit 341, nat_lit 342, nat_lit 343, nat_lit 344, nat_lit 345, nat_lit 346, nat_lit 347, nat_lit 348, nat_lit 349, nat_lit 350, nat_lit 351],
  [nat_lit 352, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 353, nat_lit 4095, nat_lit 354, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 355, nat_lit 4095, nat_lit 356, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 357, nat_lit 4095, nat_lit 358, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 359, nat_lit 4095, nat_lit 360, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 361, nat_lit 4095, nat_lit 362, nat_lit 4095],
  [nat_lit 363, nat_lit 364, nat_lit 365, nat_lit 366, nat_lit 367, nat_lit 368, nat_lit 369, nat_lit 370, nat_lit 371, nat_lit 372, nat_lit 373, nat_lit 374, nat_lit 375, nat_lit 376, nat_lit 377, nat_lit 378, nat_lit 379, nat_lit 380, nat_lit 4095, nat_lit 381, nat_lit 382, nat_lit 383, nat_lit 384, nat_lit 385, nat_lit 386, nat_lit 387, nat_lit 388, nat_lit 389, nat_lit 390, nat_lit 391, nat_lit 392, nat_lit 393],
  [nat_lit 394, nat_lit 4095, nat_lit 395, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 396, nat_lit 4095, nat_lit 397, nat_lit 4095, nat_lit 398, nat_lit 4095, nat_lit 399, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 400, nat_lit 4095, nat_lit 401, nat_lit 4095, nat_lit 402, nat_lit 4095, nat_lit 403, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 404, nat_lit 4095, nat_lit 405, nat_lit 4095, nat_lit 406, nat_lit 4095],
  [nat_lit 407, nat_lit 408, nat_lit 4095, nat_lit 409, nat_lit 410, nat_lit 4095, nat_lit 4095, nat_lit 411, nat_lit 4095, nat_lit 412, nat_lit 413, nat_lit 4095, nat_lit 414, nat_lit 4095, nat_lit 4095, nat_lit 415, nat_lit 416, nat_lit 4095, nat_lit 417, nat_lit 418, nat_lit 4095, nat_lit 419, nat_lit 420, nat_lit 4095, nat_lit 421, nat_lit 422, nat_lit 4095, nat_lit 4095, nat_lit 423, nat_lit 4095, nat_lit 424, nat_lit 425],
  [nat_lit 426, nat_lit 4095, nat_lit 427, nat_lit 4095, nat_lit 428, nat_lit 4095, nat_lit 429, nat_lit 4095, nat_lit 430, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 431, nat_lit 4095, nat_lit 432, nat_lit 4095, nat_lit 433, nat_lit 4095, nat_lit 434, nat_lit 4095, nat_lit 435, nat_lit 4095, nat_lit 436, nat_lit 4095, nat_lit 437, nat_lit 4095, nat_lit 438, nat_lit 4095, nat_lit 439, nat_lit 4095, nat_lit 440, nat_lit 4095],
  [nat_lit 441, nat_lit 442, nat_lit 443, nat_lit 444, nat_lit 445, nat_lit 446, nat_lit 447, nat_lit 448, nat_lit 449, nat_lit 450, nat_lit 451, nat_lit 452, nat_lit 453, nat_lit 454, nat_lit 455, nat_lit 456, nat_lit 457, nat_lit 458, nat_lit 459, nat_lit 460, nat_lit 461, nat_lit 462, nat_lit 4095, nat_lit 463, nat_lit 464, nat_lit 465, nat_lit 466, nat_lit 467, nat_lit 468, nat_lit 469, nat_lit 470, nat_lit 471],
  [nat_lit 472, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 473, nat_lit 4095, nat_lit 474, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 475, nat_lit 4095, nat_lit 476, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 477, nat_lit 4095, nat_lit 478, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 479, nat_lit 4095, nat_lit 480, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 481, nat_lit 4095, nat_lit 482, nat_lit 4095],
  [nat_lit 483, nat_lit 484, nat_lit 485, nat_lit 486, nat_lit 4095, nat_lit 487, nat_lit 488, nat_lit 489, nat_lit 490, nat_lit 4095, nat_lit 491, nat_lit 492, nat_lit 493, nat_lit 494, nat_lit 4095, nat_lit 495, nat_lit 496, nat_lit 497, nat_lit 498, nat_lit 4095, nat_lit 499, nat_lit 500, nat_lit 501, nat_lit 502, nat_lit 4095, nat_lit 503, nat_lit 504, nat_lit 505, nat_lit 506, nat_lit 4095, nat_lit 507, nat_lit 508],
  [nat_lit 509, nat_lit 4095, nat_lit 510, nat_lit 4095, nat_lit 511, nat_lit 4095, nat_lit 512, nat_lit 4095, nat_lit 513, nat_lit 4095, nat_lit 514, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 515, nat_lit 4095, nat_lit 516, nat_lit 4095, nat_lit 517, nat_lit 4095, nat_lit 518, nat_lit 4095, nat_lit 519, nat_lit 4095, nat_lit 520, nat_lit 4095, nat_lit 521, nat_lit 4095, nat_lit 522, nat_lit 4095, nat_lit 523, nat_lit 4095],
  [nat_lit 524, nat_lit 525, nat_lit 4095, nat_lit 526, nat_lit 527, nat_lit 4095, nat_lit 528, nat_lit 529, nat_lit 4095, nat_lit 530, nat_lit 531, nat_lit 4095, nat_lit 532, nat_lit 533, nat_lit 4095, nat_lit 534, nat_lit 535, nat_lit 4095, nat_lit 536, nat_lit 537, nat_lit 4095, nat_lit 538, nat_lit 539, nat_lit 4095, nat_lit 540, nat_lit 541, nat_lit 4095, nat_lit 542, nat_lit 543, nat_lit 4095, nat_lit 544, nat_lit 545],
  [nat_lit 546, nat_lit 4095, nat_lit 547, nat_lit 4095, nat_lit 548, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 549, nat_lit 4095, nat_lit 550, nat_lit 4095, nat_lit 551, nat_lit 4095, nat_lit 552, nat_lit 4095, nat_lit 553, nat_lit 4095, nat_lit 554, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 555, nat_lit 4095, nat_lit 556, nat_lit 4095, nat_lit 557, nat_lit 4095, nat_lit 558, nat_lit 4095, nat_lit 559, nat_lit 4095],
  [nat_lit 560, nat_lit 561, nat_lit 562, nat_lit 563, nat_lit 564, nat_lit 565, nat_lit 566, nat_lit 567, nat_lit 568, nat_lit 569, nat_lit 570, nat_lit 571, nat_lit 572, nat_lit 573, nat_lit 574, nat_lit 575, nat_lit 576, nat_lit 577, nat_lit 578, nat_lit 579, nat_lit 580, nat_lit 581, nat_lit 582, nat_lit 583, nat_lit 584, nat_lit 585, nat_lit 586, nat_lit 587, nat_lit 4095, nat_lit 588, nat_lit 589, nat_lit 590],
  [nat_lit 591, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 592, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 593, nat_lit 4095, nat_lit 594, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 595, nat_lit 4095, nat_lit 596, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 597, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 4095, nat_lit 598, nat_lit 4095, nat_lit 599, nat_lit 4095],
  [nat_lit 600, nat_lit 601, nat_lit 602, nat_lit 603, nat_lit 604, nat_lit 605, nat_lit 606, nat_lit 607, nat_lit 608, nat_lit 609, nat_lit 610, nat_lit 611, nat_lit 612, nat_lit 613, nat_lit 614, nat_lit 615, nat_lit 616, nat_lit 617, nat_lit 618, nat_lit 619, nat_lit 620, nat_lit 621, nat_lit 622, nat_lit 623, nat_lit 624, nat_lit 625, nat_lit 626, nat_lit 627, nat_lit 628, nat_lit 629, nat_lit 4095, nat_lit 630],
  [nat_lit 631, nat_lit 4095, nat_lit 632, nat_lit 4095, nat_lit 633, nat_lit 4095, nat_lit 634, nat_lit 4095, nat_lit 635, nat_lit 4095, nat_lit 636, nat_lit 4095, nat_lit 637, nat_lit 4095, nat_lit 638, nat_lit 4095, nat_lit 639, nat_lit 4095, nat_lit 640, nat_lit 4095, nat_lit 641, nat_lit 4095, nat_lit 642, nat_lit 4095, nat_lit 643, nat_lit 4095, nat_lit 644, nat_lit 4095, nat_lit 645, nat_lit 4095, nat_lit 646, nat_lit 4095]]

def pidx (L N : Nat) : Nat := nthN (nthL pidxTab (Nat.sub L 1)) (Nat.sub N 1)

/-- a member code is a classed direction in class `v` modulo `q` -/
def memOK (q p v m : Nat) : Bool :=
  and (and (and (Nat.blt m 2048) (Nat.beq (Nat.gcd (mL m) (mN m)) 1))
    (and (not (Nat.beq (Nat.mod (mL m) p) 0)) (not (Nat.beq (Nat.mod (mN m) p) 0))))
    (cond (Nat.beq (mS m) 0) (Nat.beq (Nat.mod (Nat.add (mL m) (Nat.mul (mN m) v)) q) 0)
      (Nat.beq (Nat.mod (mL m) q) (Nat.mod (Nat.mul (mN m) v) q)))

/-- members of one class: all valid, strictly increasing -/
def memsOK (q p v : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | prev, m :: l => and (and (Nat.blt prev m) (memOK q p v m)) (memsOK q p v (Nat.add m 1) l)

/-- the classes: `v < q` strictly increasing, members valid -/
def classesOK (q p : Nat) : Nat → List (Nat × List Nat) → Bool
  | _, [] => true
  | prev, c :: l => and (and (Nat.ble prev c.1) (Nat.blt c.1 q)) (and (memsOK q p c.1 0 c.2) (classesOK q p (Nat.add c.1 1) l))

def lenAll : List (Nat × List Nat) → Nat
  | [] => 0
  | c :: l => Nat.add (lenN c.2) (lenAll l)

/-- the number of classed signed box directions -/
def nClassedAux (p : Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | e :: l => cond (and (not (Nat.beq (Nat.mod e.1 p) 0)) (not (Nat.beq (Nat.mod e.2 p) 0)))
      (Nat.add 2 (nClassedAux p l)) (nClassedAux p l)
def nClassed (p : Nat) : Nat := nClassedAux p (primAll 32)

def idxs : List Nat → List Nat
  | [] => []
  | m :: l => pidx (mL m) (mN m) :: idxs l

/-- the runs builder D lists for `q` -/
def emitRuns (q : Nat) : List (Nat × List Nat) → List Nat
  | [] => []
  | c :: l => cond (and (Nat.ble 2 (lenN c.2)) (or (Nat.blt q 3) (Nat.ble (Nat.mul 2 c.1) q)))
      (List.append (idxs c.2) (4095 :: emitRuns q l)) (emitRuns q l)

def beqL : List Nat → List Nat → Bool
  | [], [] => true
  | a :: l, b :: m => and (Nat.beq a b) (beqL l m)
  | _, _ => false

def certQ (q p : Nat) (cl : List (Nat × List Nat)) (clsq : List Nat) : Bool :=
  and (and (classesOK q p 0 cl) (Nat.beq (lenAll cl) (nClassed p))) (beqL (emitRuns q cl) clsq)

/-- the stream `[v, c, m₁, …, m_c, v, c, …]` into classes (fuel `f` = number of classes) -/
def takeN : Nat → List Nat → List Nat × List Nat
  | 0, l => ([], l)
  | _ + 1, [] => ([], [])
  | n + 1, a :: l => ((a :: (takeN n l).1), (takeN n l).2)
def parseCl : Nat → List Nat → List (Nat × List Nat)
  | 0, _ => []
  | f + 1, v :: c :: l => (v, (takeN c l).1) :: parseCl f (takeN c l).2
  | _ + 1, _ => []

def nthT3 : List (Nat × Nat × Nat) → Nat → Nat × Nat × Nat
  | [], _ => (0, 0, 0)
  | a :: _, 0 => a
  | _ :: l, i + 1 => nthT3 l i

/-- a block of consecutive prime powers, from index `a`: each with its certificate -/
def certBlock (pp : List (Nat × Nat × Nat)) (cls : List (List Nat)) : Nat → List (List (Nat × List Nat)) → Bool
  | _, [] => true
  | a, cl :: l => and (certQ (nthT3 pp a).1 (nthT3 pp a).2.1 cl (nthL cls a)) (certBlock pp cls (Nat.add a 1) l)

end F12S.R6.C69
