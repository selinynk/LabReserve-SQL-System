$ErrorActionPreference = "Stop"
$pwd = "C:\Users\HUAWEI\Desktop\lab_rezervasyon_sistemi"
$htmlPath = Join-Path $pwd "temp_rapor.html"
$docxPath = Join-Path $pwd "Proje_Sunumu_Hazir.docx"

if (Test-Path $docxPath) { Remove-Item $docxPath }

$word = New-Object -ComObject Word.Application
$word.Visible = $false

Try {
    $doc = $word.Documents.Open($htmlPath)
    $doc.SaveAs2([ref]$docxPath, [ref]16) # 16 = wdFormatDocumentDefault or wdFormatDocx
    $doc.Close()
    $word.Quit()
    Write-Host "DOCX SUCCESS"
} 
Catch {
    Write-Host "Error converting: $($_.Exception.Message)"
    $word.Quit()
}
