function F = fonts()
%FONTS  Fonts of the team's design system, or Windows' own where Montserrat and Michroma are not installed.
persistent P
if isempty(P)
    have = listfonts();
    P = struct('body', pick('Montserrat Medium', 'Segoe UI'), 'strong', pick('Montserrat ExtraBold', 'Segoe UI Semibold'), ...
        'head', pick('Montserrat Black', 'Segoe UI Black'), 'tech', pick('Michroma', 'Segoe UI'));
end
F = P;
    function f = pick(want, other)
        if any(strcmpi(want, have)), f = want; else, f = other; end
    end
end
