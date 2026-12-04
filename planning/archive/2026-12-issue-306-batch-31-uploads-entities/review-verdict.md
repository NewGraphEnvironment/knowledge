# /code-check verdict (#306)

mode: branch
ended: enumeration
rounds: 4
inside-fix: yes
reviewed: 0984dbca71a169be7dbbfb664eea0427a04bfd10
set: the 37 places in upload(), _send(), _stored_md5(), trash(), pdf_children(), clear_empty() and ensure() where the code infers server state before it writes or skips (review-round4.md)
