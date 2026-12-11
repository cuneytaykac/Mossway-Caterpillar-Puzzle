# -*- coding: utf-8 -*-
"""Mossway bariyerleri: her kilitli bölge, öğretecegi kuralın malzemesinden yapılır."""
INK = '#2A1606'

THORN = '''<symbol id="barThorn" viewBox="0 0 200 70">
<path d="M-8 46 C36 14 68 62 104 34 C142 6 166 56 208 28" stroke="#2A1606" stroke-width="15" fill="none" stroke-linecap="round"/>
<path d="M-8 46 C36 14 68 62 104 34 C142 6 166 56 208 28" stroke="#4A2E14" stroke-width="9.5" fill="none" stroke-linecap="round"/>
<path d="M-8 20 C40 54 74 8 112 48 C150 20 172 60 208 14" stroke="#2A1606" stroke-width="13" fill="none" stroke-linecap="round"/>
<path d="M-8 20 C40 54 74 8 112 48 C150 20 172 60 208 14" stroke="#6B4320" stroke-width="7.5" fill="none" stroke-linecap="round"/>
<g fill="#1E4A22" stroke="#0E2C13" stroke-width="1.6">
<path d="M64 8 C76 2 86 9 81 20 C70 25 60 17 64 8Z"/><path d="M136 52 C148 46 158 53 153 64 C142 69 132 61 136 52Z"/>
<path d="M12 56 C24 50 34 57 29 68 C18 73 8 65 12 56Z"/></g>
<g fill="#F4E8CE" stroke="#2A1606" stroke-width="1.7" stroke-linejoin="round">
<path d="M20 34 l9 -14 l3 14Z"/><path d="M46 56 l-10 10 l-1 -14Z"/><path d="M74 26 l12 -9 l-1 14Z"/>
<path d="M96 44 l-4 15 l-9 -11Z"/><path d="M118 30 l11 -11 l1 15Z"/><path d="M152 20 l13 -6 l-5 14Z"/>
<path d="M174 48 l-11 9 l-1 -14Z"/><path d="M186 26 l12 -8 l-2 14Z"/><path d="M60 48 l-12 7 l2 -14Z"/>
<path d="M130 58 l-3 14 l-10 -10Z"/></g>
<g stroke="#190920" stroke-width="1.5">
<circle cx="118" cy="22" r="4.6" fill="#3A1856"/><circle cx="126" cy="18" r="4" fill="#4C2070"/><circle cx="123" cy="27" r="3.6" fill="#2B1140"/>
<circle cx="34" cy="20" r="4.2" fill="#3A1856"/><circle cx="41" cy="24" r="3.6" fill="#4C2070"/>
<circle cx="168" cy="36" r="4.4" fill="#3A1856"/><circle cx="175" cy="32" r="3.5" fill="#4C2070"/></g>
</symbol>'''


def _posts():
    out = []
    for x in (6, 54, 102, 150, 186):
        out.append(f'<path d="M{x} 20 L{x+8} 7 L{x+16} 20 L{x+16} 74 L{x} 74Z" fill="#A9682E" stroke="{INK}" '
                   'stroke-width="2.6" stroke-linejoin="round"/>')
    return ''.join(out)


def _nails():
    out = []
    for x in (14, 62, 110, 158, 194):
        for y in (29, 55):
            out.append(f'<circle cx="{x}" cy="{y}" r="2.4" fill="#6B4320" stroke="{INK}" stroke-width="1.3"/>')
    return ''.join(out)


FENCE = f'''<symbol id="barFence" viewBox="0 0 200 80">
{_posts()}
<rect x="-10" y="24" width="216" height="11" rx="5" fill="#D89A55" stroke="{INK}" stroke-width="2.6"/>
<rect x="-10" y="50" width="216" height="11" rx="5" fill="#D89A55" stroke="{INK}" stroke-width="2.6"/>
<path d="M4 12 L200 66 L194 77 L-2 23Z" fill="#C98A4A" stroke="{INK}" stroke-width="2.6" stroke-linejoin="round"/>
{_nails()}
<circle cx="86" cy="40" r="3" fill="#6B4320" stroke="{INK}" stroke-width="1.4"/>
</symbol>'''

LOG = f'''<symbol id="barLog" viewBox="0 0 200 84">
<rect x="-14" y="16" width="190" height="54" rx="18" fill="#7A4A22" stroke="{INK}" stroke-width="3"/>
<path d="M-6 32 C40 28 96 36 150 31" stroke="#5E3517" stroke-width="3.4" fill="none" stroke-linecap="round"/>
<path d="M-6 46 C44 51 100 43 152 49" stroke="#5E3517" stroke-width="3" fill="none" stroke-linecap="round"/>
<path d="M18 58 C52 61 90 56 128 60" stroke="#5E3517" stroke-width="2.4" fill="none" stroke-linecap="round"/>
<g fill="#4FA61C" stroke="#2A5A10" stroke-width="1.8">
<path d="M14 18 C26 10 42 14 40 22 C30 27 16 25 14 18Z"/>
<path d="M78 16 C92 9 110 13 106 22 C94 26 80 24 78 16Z"/>
</g>
<ellipse cx="166" cy="43" rx="14" ry="27" fill="#D9A066" stroke="{INK}" stroke-width="3"/>
<ellipse cx="166" cy="43" rx="9" ry="18" fill="none" stroke="#B07A40" stroke-width="2.4"/>
<ellipse cx="166" cy="43" rx="5" ry="11" fill="{INK}"/>
</symbol>'''


DEW = '<symbol id="barDew" viewBox="0 0 200 96"><path d="M0 12 C-15 36 -12 34 -2 56 C12 34 15 36 0 12Z" fill="#20531F" stroke="#0E2A0A" stroke-width="2"/><path d="M36 12 C21 36 24 42 39 64 C48 42 51 36 36 12Z" fill="#20531F" stroke="#0E2A0A" stroke-width="2"/><path d="M74 12 C59 36 62 48 71 70 C86 48 89 36 74 12Z" fill="#20531F" stroke="#0E2A0A" stroke-width="2"/><path d="M112 12 C97 36 100 36 116 58 C124 36 127 36 112 12Z" fill="#20531F" stroke="#0E2A0A" stroke-width="2"/><path d="M150 12 C135 36 138 44 147 66 C162 44 165 36 150 12Z" fill="#20531F" stroke="#0E2A0A" stroke-width="2"/><path d="M188 12 C173 36 176 38 191 60 C200 38 203 36 188 12Z" fill="#20531F" stroke="#0E2A0A" stroke-width="2"/><path d="M-10 12 C50 3 140 20 210 10" stroke="#2A1606" stroke-width="14" fill="none" stroke-linecap="round"/><path d="M-10 12 C50 3 140 20 210 10" stroke="#3A5E2A" stroke-width="9" fill="none" stroke-linecap="round"/><path d="M-10 9 C50 0 140 17 210 7" stroke="#5F9044" stroke-width="3" fill="none" stroke-linecap="round" opacity=".85"/><path d="M18 12 C3 36 6 54 15 76 C30 54 33 36 18 12Z" fill="#2F6B33" stroke="#15340F" stroke-width="2.2"/><path d="M18 17 Q16 47 15 71" stroke="#4E9644" stroke-width="2.1" fill="none"/><path d="M17 31 l-9 -5 M17 31 l9 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M17 44 l-7 -5 M17 44 l7 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M17 57 l-5 -5 M17 57 l5 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M11 34 C7 44 9 58 15 64" stroke="#DFF7C8" stroke-width="3.4" fill="none" stroke-linecap="round" opacity=".34"/><path d="M56 12 C41 36 44 70 60 92 C68 70 71 36 56 12Z" fill="#2F6B33" stroke="#15340F" stroke-width="2.2"/><path d="M56 17 Q58 56 60 87" stroke="#4E9644" stroke-width="2.1" fill="none"/><path d="M57 36 l-9 -5 M57 36 l9 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M57 52 l-7 -5 M57 52 l7 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M58 68 l-5 -5 M58 68 l5 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M49 34 C45 52 47 70 53 78" stroke="#DFF7C8" stroke-width="3.4" fill="none" stroke-linecap="round" opacity=".34"/><path d="M94 12 C79 36 82 50 90 72 C106 50 109 36 94 12Z" fill="#2F6B33" stroke="#15340F" stroke-width="2.2"/><path d="M94 17 Q92 45 90 67" stroke="#4E9644" stroke-width="2.1" fill="none"/><path d="M93 30 l-9 -5 M93 30 l9 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M93 42 l-7 -5 M93 42 l7 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M92 54 l-5 -5 M92 54 l5 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M87 34 C83 42 85 55 91 61" stroke="#DFF7C8" stroke-width="3.4" fill="none" stroke-linecap="round" opacity=".34"/><path d="M132 12 C117 36 120 66 135 88 C144 66 147 36 132 12Z" fill="#2F6B33" stroke="#15340F" stroke-width="2.2"/><path d="M132 17 Q134 54 135 83" stroke="#4E9644" stroke-width="2.1" fill="none"/><path d="M133 35 l-9 -5 M133 35 l9 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M133 50 l-7 -5 M133 50 l7 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M133 65 l-5 -5 M133 65 l5 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M125 34 C121 50 123 67 129 74" stroke="#DFF7C8" stroke-width="3.4" fill="none" stroke-linecap="round" opacity=".34"/><path d="M170 12 C155 36 158 56 167 78 C182 56 185 36 170 12Z" fill="#2F6B33" stroke="#15340F" stroke-width="2.2"/><path d="M170 17 Q168 48 167 73" stroke="#4E9644" stroke-width="2.1" fill="none"/><path d="M169 32 l-9 -5 M169 32 l9 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M169 45 l-7 -5 M169 45 l7 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M169 58 l-5 -5 M169 58 l5 -5" stroke="#4E9644" stroke-width="1.5" fill="none" stroke-linecap="round"/><path d="M163 34 C159 45 161 60 167 66" stroke="#DFF7C8" stroke-width="3.4" fill="none" stroke-linecap="round" opacity=".34"/><ellipse cx="15" cy="84" rx="5.8" ry="7.7" fill="#4FC3F7" stroke="#2A1606" stroke-width="1.8"/><path d="M12.4 83.4 A2.9 2.9 0 0 0 14.7 88.1" stroke="#FFFFFF" stroke-width="1.5" fill="none" stroke-linecap="round"/><circle cx="16.7" cy="81.1" r="1.2" fill="#FFFFFF" opacity=".9"/><ellipse cx="60" cy="100" rx="5.8" ry="7.7" fill="#4FC3F7" stroke="#2A1606" stroke-width="1.8"/><path d="M57.4 99.4 A2.9 2.9 0 0 0 59.7 104.1" stroke="#FFFFFF" stroke-width="1.5" fill="none" stroke-linecap="round"/><circle cx="61.7" cy="97.1" r="1.2" fill="#FFFFFF" opacity=".9"/><ellipse cx="90" cy="80" rx="5.8" ry="7.7" fill="#4FC3F7" stroke="#2A1606" stroke-width="1.8"/><path d="M87.4 79.4 A2.9 2.9 0 0 0 89.7 84.1" stroke="#FFFFFF" stroke-width="1.5" fill="none" stroke-linecap="round"/><circle cx="91.7" cy="77.1" r="1.2" fill="#FFFFFF" opacity=".9"/><ellipse cx="135" cy="96" rx="5.8" ry="7.7" fill="#4FC3F7" stroke="#2A1606" stroke-width="1.8"/><path d="M132.4 95.4 A2.9 2.9 0 0 0 134.7 100.1" stroke="#FFFFFF" stroke-width="1.5" fill="none" stroke-linecap="round"/><circle cx="136.7" cy="93.1" r="1.2" fill="#FFFFFF" opacity=".9"/><ellipse cx="167" cy="86" rx="5.8" ry="7.7" fill="#4FC3F7" stroke="#2A1606" stroke-width="1.8"/><path d="M164.4 85.4 A2.9 2.9 0 0 0 166.7 90.1" stroke="#FFFFFF" stroke-width="1.5" fill="none" stroke-linecap="round"/><circle cx="168.7" cy="83.1" r="1.2" fill="#FFFFFF" opacity=".9"/><ellipse cx="50" cy="62" rx="4.2" ry="5.5" fill="#4FC3F7" stroke="#2A1606" stroke-width="1.8"/><path d="M48.1 61.6 A2.1 2.1 0 0 0 49.8 64.9" stroke="#FFFFFF" stroke-width="1.5" fill="none" stroke-linecap="round"/><circle cx="51.3" cy="59.9" r="0.8" fill="#FFFFFF" opacity=".9"/><ellipse cx="146" cy="70" rx="3.8" ry="5.0" fill="#4FC3F7" stroke="#2A1606" stroke-width="1.8"/><path d="M144.3 69.6 A1.9 1.9 0 0 0 145.8 72.7" stroke="#FFFFFF" stroke-width="1.5" fill="none" stroke-linecap="round"/><circle cx="147.1" cy="68.1" r="0.8" fill="#FFFFFF" opacity=".9"/><ellipse cx="66" cy="112" rx="4.6" ry="6.1" fill="#4FC3F7" opacity=".75"/><path d="M63.9 111.5 A2.3 2.3 0 0 0 65.8 115.2" stroke="#FFFFFF" stroke-width="1.5" fill="none" stroke-linecap="round"/><circle cx="67.4" cy="109.7" r="0.9" fill="#FFFFFF" opacity=".9"/><path d="M66 96 L66 104" stroke="#4FC3F7" stroke-width="2.4" opacity=".45" stroke-linecap="round"/><ellipse cx="124" cy="104" rx="3.6" ry="4.8" fill="#4FC3F7" opacity=".75"/><path d="M122.4 103.6 A1.8 1.8 0 0 0 123.8 106.5" stroke="#FFFFFF" stroke-width="1.5" fill="none" stroke-linecap="round"/><circle cx="125.1" cy="102.2" r="0.7" fill="#FFFFFF" opacity=".9"/><path d="M124 92 L124 98" stroke="#4FC3F7" stroke-width="2" opacity=".4" stroke-linecap="round"/></symbol>'

VINE = '<symbol id="barVine" viewBox="0 0 200 80"><g transform="translate(22 16) rotate(-22) scale(1.0)"><path d="M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z" fill="#255A28" stroke="#0E2A0A" stroke-width="2.2" stroke-linejoin="round"/><path d="M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2" stroke="#3C7A3E" stroke-width="1.4" fill="none" stroke-linecap="round"/></g><g transform="translate(96 66) rotate(160) scale(1.05)"><path d="M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z" fill="#255A28" stroke="#0E2A0A" stroke-width="2.2" stroke-linejoin="round"/><path d="M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2" stroke="#3C7A3E" stroke-width="1.4" fill="none" stroke-linecap="round"/></g><g transform="translate(176 20) rotate(24) scale(0.9)"><path d="M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z" fill="#255A28" stroke="#0E2A0A" stroke-width="2.2" stroke-linejoin="round"/><path d="M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2" stroke="#3C7A3E" stroke-width="1.4" fill="none" stroke-linecap="round"/></g><path d="M-12 24 C24 48 48 8 82 30 C114 50 132 14 164 28 C186 38 198 20 187 13" stroke="#2A1606" stroke-width="16" fill="none" stroke-linecap="round"/><path d="M-12 24 C24 48 48 8 82 30 C114 50 132 14 164 28 C186 38 198 20 187 13" stroke="#3E7A3A" stroke-width="10" fill="none" stroke-linecap="round"/><g transform="translate(0 -2.4)"><path d="M-12 24 C24 48 48 8 82 30 C114 50 132 14 164 28 C186 38 198 20 187 13" stroke="#63A851" stroke-width="3.2" fill="none" stroke-linecap="round" opacity=".7"/></g><path d="M-12 58 C20 32 42 70 72 48 C98 29 122 62 150 44 C170 31 188 48 179 60 C173 69 161 63 166 53" stroke="#2A1606" stroke-width="16" fill="none" stroke-linecap="round"/><path d="M-12 58 C20 32 42 70 72 48 C98 29 122 62 150 44 C170 31 188 48 179 60 C173 69 161 63 166 53" stroke="#3E7A3A" stroke-width="10" fill="none" stroke-linecap="round"/><g transform="translate(0 -2.4)"><path d="M-12 58 C20 32 42 70 72 48 C98 29 122 62 150 44 C170 31 188 48 179 60 C173 69 161 63 166 53" stroke="#63A851" stroke-width="3.2" fill="none" stroke-linecap="round" opacity=".7"/></g><path d="M68 24 C78 28 88 38 95 45" stroke="#2A1606" stroke-width="16" fill="none" stroke-linecap="round"/><path d="M68 24 C78 28 88 38 95 45" stroke="#3E7A3A" stroke-width="10" fill="none" stroke-linecap="round"/><path d="M30 30 C38 22 50 26 47 36 C45 42 37 41 38 35" stroke="#5EA64C" stroke-width="2.6" fill="none" stroke-linecap="round"/><path d="M128 52 C136 44 148 48 145 58 C143 64 135 63 136 57" stroke="#5EA64C" stroke-width="2.6" fill="none" stroke-linecap="round"/><g transform="translate(58 14) rotate(-12) scale(1.25)"><path d="M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z" fill="#357A38" stroke="#15340F" stroke-width="2.2" stroke-linejoin="round"/><path d="M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2" stroke="#5EA64C" stroke-width="1.4" fill="none" stroke-linecap="round"/></g><g transform="translate(140 66) rotate(172) scale(1.2)"><path d="M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z" fill="#357A38" stroke="#15340F" stroke-width="2.2" stroke-linejoin="round"/><path d="M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2" stroke="#5EA64C" stroke-width="1.4" fill="none" stroke-linecap="round"/></g><g transform="translate(14 56) rotate(-150) scale(1.1)"><path d="M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z" fill="#357A38" stroke="#15340F" stroke-width="2.2" stroke-linejoin="round"/><path d="M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2" stroke="#5EA64C" stroke-width="1.4" fill="none" stroke-linecap="round"/></g><g transform="translate(186 54) rotate(150) scale(1.0)"><path d="M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z" fill="#357A38" stroke="#15340F" stroke-width="2.2" stroke-linejoin="round"/><path d="M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2" stroke="#5EA64C" stroke-width="1.4" fill="none" stroke-linecap="round"/></g><g transform="translate(88 20) rotate(16) scale(0.95)"><path d="M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z" fill="#357A38" stroke="#15340F" stroke-width="2.2" stroke-linejoin="round"/><path d="M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2" stroke="#5EA64C" stroke-width="1.4" fill="none" stroke-linecap="round"/></g><g stroke="#190920" stroke-width="1.5"><circle cx="106" cy="62" r="4.4" fill="#3A1856"/><circle cx="113" cy="58" r="3.6" fill="#4C2070"/><circle cx="110" cy="67" r="3.2" fill="#2B1140"/></g></symbol>'

BARS = {
    'thorn': dict(sym=THORN, id='barThorn', h=70, label='Diken çalısı',
                  note='Kuralsız bölgeler · varsayılan', anim='slide'),
    'fence': dict(sym=FENCE, id='barFence', h=80, label='Tahta çit',
                  note='Bölge 3 · Çitler', anim='gate'),
    'log':   dict(sym=LOG, id='barLog', h=84, label='Devrilmiş kütük',
                  note='Bölge 5 · Kütük tünelleri', anim='roll'),
    'dew':   dict(sym=DEW, id='barDew', h=96, label='Çiy perdesi',
                  note='Bölge 9 · Kaygan yapraklar', anim='lift'),
    'vine':  dict(sym=VINE, id='barVine', h=80, label='Sarmaşık düğümü',
                  note='Bölge 13 · Kıvrık dallar', anim='unwind'),
}

# yarım bariyerlerin açılma hareketleri
KEYS = {
 'slide': ('@keyframes hlf-L{0%,14%{transform:translateX(0) rotate(0)}46%,90%{transform:translateX(-255px) rotate(-7deg)}100%{transform:translateX(0) rotate(0)}}'
           '@keyframes hlf-R{0%,14%{transform:translateX(0) rotate(0)}46%,90%{transform:translateX(255px) rotate(7deg)}100%{transform:translateX(0) rotate(0)}}',
           '0 50%', '100% 50%'),
 'gate':  ('@keyframes hlf-L{0%,14%{transform:rotate(0)}46%,90%{transform:rotate(-82deg)}100%{transform:rotate(0)}}'
           '@keyframes hlf-R{0%,14%{transform:rotate(0)}46%,90%{transform:rotate(82deg)}100%{transform:rotate(0)}}',
           '4% 100%', '96% 100%'),
 'roll':  ('@keyframes hlf-L{0%,14%{transform:translateX(0) rotate(0)}46%,90%{transform:translateX(-250px) rotate(-390deg)}100%{transform:translateX(0) rotate(0)}}'
           '@keyframes hlf-R{0%,14%{transform:translateX(0) rotate(0)}46%,90%{transform:translateX(250px) rotate(390deg)}100%{transform:translateX(0) rotate(0)}}',
           '50% 50%', '50% 50%'),
 'lift':  ('@keyframes hlf-L{0%,14%{transform:translateY(0) rotate(0)}46%,90%{transform:translateY(-104px) rotate(-5deg)}100%{transform:translateY(0) rotate(0)}}'
           '@keyframes hlf-R{0%,14%{transform:translateY(0) rotate(0)}46%,90%{transform:translateY(-104px) rotate(5deg)}100%{transform:translateY(0) rotate(0)}}',
           '0 0', '100% 0'),
 'unwind':('@keyframes hlf-L{0%,14%{transform:translateX(0) rotate(0)}46%,90%{transform:translateX(-245px) rotate(165deg)}100%{transform:translateX(0) rotate(0)}}'
           '@keyframes hlf-R{0%,14%{transform:translateX(0) rotate(0)}46%,90%{transform:translateX(245px) rotate(-165deg)}100%{transform:translateX(0) rotate(0)}}',
           '50% 50%', '50% 50%'),
}

def band(key, top, cls=True, w=390):
    """Bariyer bandı: iki yarım, sağ olan aynalanmış."""
    b = BARS[key]; h = b['h']
    cl, cr = ('hL', 'hR') if cls else ('', '')
    return (f'<div aria-hidden="true" style="position:absolute;left:0;right:0;top:{top}px;height:{h}px">'
            f'<svg class="{cl}" width="200" height="{h}" viewBox="0 0 200 {h}" style="position:absolute;left:-6px;top:0">'
            f'<use href="#{b["id"]}" width="200" height="{h}"/></svg>'
            f'<svg class="{cr}" width="200" height="{h}" viewBox="0 0 200 {h}" style="position:absolute;left:{w-194}px;top:0">'
            f'<g transform="translate(200 0) scale(-1 1)"><use href="#{b["id"]}" width="200" height="{h}"/></g></svg>'
            '</div>')
