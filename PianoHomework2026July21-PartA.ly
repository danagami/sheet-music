\version "2.24.0"

\header {
  tagline = ""
}

\markup {
  \fontsize #1.5 \bold "                           Piano Homework 2026 July 21 - Part A"
}

\markup \vspace #2
\markup {
  \fontsize #1.5 \bold "4/4"
}

\markup \vspace #1

\score {
  <<
    \new Devnull {
      s1 s1 s1 \break
      s1 s1 s1 \break
      s1 s1 s1 \break
      s1 s1 s1 \break
      s1 s1 \break
    }

    \new ChordNames {
      \numericTimeSignature
      \chordmode {
        \time 4/4
        % Line 1
        c2 g2 | c2 a2:m | c2 a2:m |
        
        % Line 2
        f2 g2 | c2 g2 | c2 f4 g4 |
        
        % Line 3
        a2:m f2 | g2 e2 | a1:m |
        
        % Line 4
        f1 | a1:m | f1 |
        
        % Line 5 (2 measures, no extra spacer)
        c2 g2 | c1 \bar "||"
      }
    }

    \new RhythmicStaff {
      \time 4/4
      \omit Staff.TimeSignature
      % Line 1
      c2 c2 | c2 c2 | c2 c2 |
      
      % Line 2
      c2 c2 | c2 c2 | c2 c4 c4 |
      
      % Line 3
      c2 c2 | c2 c2 | c1 |
      
      % Line 4
      c1 | c1 | c1 |
      
      % Line 5
      c2 c2 | c1
    }
  >>
  \layout {
    indent = #0
    ragged-right = ##f
    ragged-last = ##f
    \context {
      \Score
      \override SpacingSpanner.uniform-stretching = ##t
      \override SpacingSpanner.strict-note-spacing = ##f
    }
  }
}