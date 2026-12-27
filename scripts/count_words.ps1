param(
    [Parameter(Mandatory = $true)]
    [string]$Path,
    [int]$Wpm = 140,
    [ValidateSet("strict", "baseline")]
    [string]$Mode = "strict"
)

if (-not (Test-Path -LiteralPath $Path)) {
    Write-Error "File not found: $Path"
    exit 1
}

function Count-Words([string]$text) {
    if ([string]::IsNullOrWhiteSpace($text)) { return 0 }
    return @($text -split '\s+' | Where-Object { $_ -ne '' }).Count
}

$resolved = (Resolve-Path -LiteralPath $Path).Path
$leaf = Split-Path -Leaf $resolved
$lines = [System.IO.File]::ReadAllLines($resolved, [System.Text.UTF8Encoding]::new($false))
$fullText = $lines -join "`n"

# 1. Top 4-line Hindi metadata header detection
$headerLineCount = 0
if ($lines.Count -ge 4 -and
    $lines[0].TrimStart().StartsWith("एपिसोड ") -and
    $lines[1].TrimStart().StartsWith("सीरीज़:") -and
    $lines[2].TrimStart().StartsWith("ऑडियो घंटा:") -and
    $lines[3].TrimStart().StartsWith("अंदाज़:")) {
    $headerLineCount = 4
}

$headerText = if ($headerLineCount -gt 0) { ($lines[0..($headerLineCount - 1)] -join "`n") } else { "" }
$bodyRaw = if ($headerLineCount -gt 0 -and $lines.Count -gt $headerLineCount) {
    ($lines[$headerLineCount..($lines.Count - 1)] -join "`n")
} else {
    $fullText
}

# Pure story text = exclude top 4-line header, HTML comments, and scene divider '---'
$pure = [regex]::Replace($bodyRaw, '<!--.*?-->', '', 'Singleline')
$pure = [regex]::Replace($pure, '(?m)^---\s*$', '')

$headerWords = Count-Words $headerText
$storyWords = Count-Words $pure
$totalWords = Count-Words $fullText

$estMin = [math]::Round($storyWords / $Wpm, 2, [MidpointRounding]::AwayFromZero)
$estHrs = [math]::Round(($storyWords / $Wpm) / 60, 2, [MidpointRounding]::AwayFromZero)

# 2. Title Gate (from line 1: "एपिसोड N: <Title>")
$titleText = ""
$titleWords = 0
$titlePass = "NO HEADER"
if ($headerLineCount -eq 4 -and $lines[0] -match '^एपिसोड\s+\d+:\s*(.+)$') {
    $titleText = $matches[1].Trim()
    $titleWords = Count-Words $titleText
    $hasBadChars = $titleText -match '[A-Za-z0-9\[\]\(\)\-\—\–\,\.\!\?\:\;''""।]'
    $titlePass = if ($titleWords -ge 2 -and $titleWords -le 3 -and -not $hasBadChars) { "PASS" } else { "FLAG ($titleWords words / check chars)" }
}

# 3. Scene Count & Per-Scene Balance
$sceneMatches = [regex]::Matches($bodyRaw, '<!--\s*(सीन|Scene)\s*\d+\s*-->')
$sceneCount = $sceneMatches.Count
$hrCount = ([regex]::Matches($bodyRaw, '(?m)^---\s*$')).Count
$sceneBalances = @()
if ($sceneCount -gt 0) {
    $chunks = [regex]::Split($bodyRaw, '<!--\s*(सीन|Scene)\s*\d+\s*-->')
    # Odd indices are capture groups ("सीन"/"Scene"); pick chunks after marker
    $splitByMarker = [regex]::Split($bodyRaw, '<!--\s*(?:सीन|Scene)\s*\d+\s*-->')
    for ($i = 1; $i -lt $splitByMarker.Count; $i++) {
        $seg = [regex]::Replace($splitByMarker[$i], '(?m)^---\s*$', '')
        $seg = [regex]::Replace($seg, '<!--.*?-->', '', 'Singleline')
        $sceneBalances += "S$i=$(Count-Words $seg)"
    }
}

# 4. Audio & Format Gate Checks
$uiSfxPattern = '(?<![\p{L}\p{M}])(बीप|क्लिक|टिक[\s\-]टिक|डिंग|बज़र|ट्रिन[\s\-]ट्रिन|ठक[\s\-]ठक|छन[\s\-]छन|खट[\s\-]खट)(?![\p{L}\p{M}])'
$uiSfxHits = [regex]::Matches($pure, $uiSfxPattern)
$italicSfxHits = [regex]::Matches($pure, '(?<!\*)\*[^*\r\n]{1,18}[!\.]\*(?!\*)')
$clockHits = [regex]::Matches($pure, '(\d{1,2}:\d{2}|बजकर|बजे|एएम|पीएम|\bAM\b|\bPM\b)')
$metaHits = [regex]::Matches($pure, '(अगले एपिसोड|नेक्स्ट एपिसोड|Next [Ee]pisode|\bEp(?:isode)?\s*\d+|एपिसोड\s*\d+)')
$backtickHits = [regex]::Matches($pure, '`')
$engHits = [regex]::Matches($pure, '\b[A-Za-z]{2,}\b')
$codeHits = [regex]::Matches($pure, '\b(?=[A-Za-z0-9\-]*\d)(?=[A-Za-z0-9\-]*[A-Za-z])[A-Za-z0-9\-]{4,}\b')
$quoteHits = [regex]::Matches($pure, '["“”]')
$dandaCount = ([regex]::Matches($pure, '।')).Count
$periodCount = ([regex]::Matches($pure, '\.')).Count
$nuktaLessHits = [regex]::Matches($pure, '(बडी|खडी|लडकी|लडके|पडता|पडती|पडते|धडकन|बढा|बढकर|पडे|छोडिए|छोड(?!\u093C)|उडान|भीड|चढ(?!\u093C)|अडक|लडखडा|अडने|सड(?!\u093C)|गडबडा|गडगडा|बढ(?!\u093C)|तडक|पडना|पडने|छोडकर|छोडो|पकड(?!\u093C))')

# 5. Motif / Crutch Watch
$frostCount = ([regex]::Matches($pure, '(बर्फ|बर्फील|पाला|ठंड)')).Count
$threeHundredCount = ([regex]::Matches($pure, 'तीन सौ')).Count
$twentyFiveCount = ([regex]::Matches($pure, 'पच्चीस फुट')).Count
$parijaatCount = ([regex]::Matches($pure, 'पारिजात')).Count
$simileMatches = [regex]::Matches($pure, '(\S+\s+(?:जैसा|जैसी|जैसे)\s+\S+)')
$simileGroups = $simileMatches | Group-Object Value | Where-Object { $_.Count -gt 1 } | Sort-Object Count -Descending

# 6. Range Status
$pocketStatus = if ($storyWords -ge 1000 -and $storyWords -le 5000) { "PASS (1000-5000)" } else { "FAIL (1000-5000)" }
$targetStatus = if ($storyWords -ge 2500 -and $storyWords -le 2800) {
    if ($storyWords -ge 2600 -and $storyWords -le 2720) { "PASS (SWEET SPOT 2600-2720)" } else { "PASS (2500-2800)" }
} else { "FLAG (outside 2500-2800)" }

Write-Output "=== VERIFICATION GATE REPORT ($Mode mode) ==="
Write-Output "File: $leaf"
Write-Output "Header detected: $(if ($headerLineCount -eq 4) { 'YES (4 lines)' } else { 'NO' }) | Header words: $headerWords"
Write-Output "Title: '$titleText' ($titleWords words) -> $titlePass"
Write-Output "Pure story words: $storyWords | Total words (incl. header): $totalWords"
Write-Output "Target band check: $targetStatus | Pocket FM check: $pocketStatus"
Write-Output "Est. audio (@ $Wpm WPM, pure story): $estMin min ($estHrs h)"
Write-Output "Scenes: $sceneCount (HR dividers: $hrCount)$(if ($sceneBalances.Count -gt 0) { ' | ' + ($sceneBalances -join ', ') })"
Write-Output "SFX(UI/onomatopoeia): $($uiSfxHits.Count)$(if ($uiSfxHits.Count -gt 0) { ' [' + (($uiSfxHits | ForEach-Object { $_.Value }) -join ', ') + ']' }) | ItalicSFX: $($italicSfxHits.Count)"
Write-Output "Clock: $($clockHits.Count)$(if ($clockHits.Count -gt 0) { ' [' + (($clockHits | ForEach-Object { $_.Value }) -join ', ') + ']' }) | Meta: $($metaHits.Count) | Backticks: $($backtickHits.Count) | Quotes: $($quoteHits.Count)"
Write-Output "EnglishCount: $($engHits.Count)$(if ($engHits.Count -gt 0) { ' [' + (($engHits | ForEach-Object { $_.Value }) -join ', ') + ']' }) | CodeStrings: $($codeHits.Count)"
Write-Output "Punctuation -> Danda(।): $dandaCount | ASCII(.): $periodCount | Nukta-less ड/ढ flags: $($nuktaLessHits.Count)"
Write-Output "Motif Watch -> बर्फ/पाला/ठंड: $frostCount | तीन सौ: $threeHundredCount | पच्चीस फुट: $twentyFiveCount | पारिजात: $parijaatCount"
if ($simileGroups) {
    $sg = ($simileGroups | ForEach-Object { "$($_.Name) ($($_.Count)x)" }) -join ", "
    Write-Output "Repeated Similes (>1x): $sg"
} else {
    Write-Output "Repeated Similes (>1x): 0"
}

if ($Mode -eq "strict") {
    $fails = @()
    if ($headerLineCount -ne 4) { $fails += "Missing 4-line header" }
    if ($titlePass -ne "PASS") { $fails += "Title Gate" }
    if ($storyWords -lt 2500 -or $storyWords -gt 2800) { $fails += "Pure words outside 2500-2800" }
    if ($sceneCount -ne 3) { $fails += "Scenes != 3" }
    if ($uiSfxHits.Count -gt 0) { $fails += "UI/SFX > 0" }
    if ($italicSfxHits.Count -gt 0) { $fails += "ItalicSFX > 0" }
    if ($clockHits.Count -gt 1) { $fails += "Clock > 1" }
    if ($metaHits.Count -gt 0) { $fails += "Meta > 0" }
    if ($backtickHits.Count -gt 0) { $fails += "Backticks > 0" }
    if ($quoteHits.Count -gt 0) { $fails += "Quotes > 0" }
    if ($engHits.Count -gt 0) { $fails += "EnglishCount > 0" }
    if ($codeHits.Count -gt 0) { $fails += "CodeStrings > 0" }
    if ($periodCount -gt 0) { $fails += "ASCII period (.) used instead of ।" }
    if ($nuktaLessHits.Count -gt 0) { $fails += "Nukta-less ड/ढ words > 0" }
    if ($fails.Count -eq 0) {
        Write-Output "STRICT RESULT: ALL GATES PASSED"
    } else {
        Write-Output "STRICT RESULT: REVIEW NEEDED -> $($fails -join '; ')"
    }
}
