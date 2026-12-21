String buildInvoicePdf({
  required String invoiceNumber,
  required String outletName,
  required String planName,
  required int taxablePaise,
  required int gstPaise,
  required int totalPaise,
  required String gstStatus,
  required String paymentReference,
  required DateTime issuedAt,
}) {
  final body = [
    'Schedulify Private Limited',
    'Tax Invoice $invoiceNumber',
    'Outlet: $outletName',
    'Plan: $planName',
    'Taxable value: ${(taxablePaise / 100).toStringAsFixed(2)}',
    gstStatus == 'CONFIRMED'
        ? 'GST: ${(gstPaise / 100).toStringAsFixed(2)}'
        : 'GST: pending CA confirmation',
    'Total: ${(totalPaise / 100).toStringAsFixed(2)}',
    'Payment reference: $paymentReference',
    'Issued: ${issuedAt.toIso8601String()}',
  ].join('\n');
  final stream = 'BT /F1 12 Tf 50 750 Td (${_escape(body.replaceAll('\n', ') Tj T* ('))}) Tj ET';
  final objects = [
    '1 0 obj << /Type /Catalog /Pages 2 0 R >> endobj\n',
    '2 0 obj << /Type /Pages /Kids [3 0 R] /Count 1 >> endobj\n',
    '3 0 obj << /Type /Page /Parent 2 0 R /MediaBox [0 0 612 792] /Contents 4 0 R /Resources << /Font << /F1 5 0 R >> >> >> endobj\n',
    '4 0 obj << /Length ${stream.length} >> stream\n$stream\nendstream endobj\n',
    '5 0 obj << /Type /Font /Subtype /Type1 /BaseFont /Helvetica >> endobj\n',
  ];
  final buffer = StringBuffer('%PDF-1.4\n');
  final offsets = <int>[0];
  for (final object in objects) {
    offsets.add(buffer.length);
    buffer.write(object);
  }
  final xref = buffer.length;
  buffer.write('xref\n0 ${objects.length + 1}\n');
  buffer.write('0000000000 65535 f \n');
  for (var i = 1; i < offsets.length; i++) {
    buffer.write('${offsets[i].toString().padLeft(10, '0')} 00000 n \n');
  }
  buffer.write(
    'trailer << /Size ${objects.length + 1} /Root 1 0 R >>\nstartxref\n$xref\n%%EOF\n',
  );
  return buffer.toString();
}

String _escape(String value) =>
    value.replaceAll('\\', '\\\\').replaceAll('(', '\\(').replaceAll(')', '\\)');
