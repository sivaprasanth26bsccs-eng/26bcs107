import 'dart:convert';

import '../models/pdf_annotation.dart';
import '../models/research_paper.dart';

/// Generates open, portable exports (BibTeX, Markdown notes, JSON backup).
class ExportService {
  String exportBibTex(List<ResearchPaper> papers) {
    return papers.map((p) => p.toCitation().toBibTex()).join('\n\n');
  }

  String exportMarkdownNotes(
    ResearchPaper paper,
    List<PdfAnnotation> annotations,
  ) {
    final buffer = StringBuffer()
      ..writeln('# ${paper.title}')
      ..writeln()
      ..writeln('- **Venue:** ${paper.venue} (${paper.year})')
      ..writeln('- **Status:** ${paper.readingStatus.name}')
      ..writeln('- **Progress:** ${(paper.readingProgress * 100).round()}%')
      ..writeln()
      ..writeln('## Annotations');

    if (annotations.isEmpty) {
      buffer.writeln('_No annotations recorded yet._');
    } else {
      for (final note in annotations) {
        buffer.writeln(
          '- **Page ${note.pageNumber} [${note.type.name}]:** ${note.content}',
        );
      }
    }
    return buffer.toString();
  }

  String exportLibraryJson(List<ResearchPaper> papers) {
    return const JsonEncoder.withIndent('  ')
        .convert(papers.map((p) => p.toJson()).toList());
  }
}
