Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566742;
	b=NPy6BGhcRP2Wc9PNRsTkB5N1LpXuvTpaeY118ugleM+R0xEC8mWgBhg7vabG4xkyz0fi
	 F6g9ulA/VLc7YI0sb4gGkxEs75RAhpwfPyx1bWicvPvmfYvW5rnBb36tXU3XUSPxowewi
	 jisfO20T9XbH+4IP/Bnd/2hTT2heeRm1h6IlXKdSTyuQnCFsmFcAD4VDa385sqbBocDDf
	 EY9heN4uTmtb/tAaqa+L9C9BTCEtjJC9YptO9Q4fwCtpgkrrCbLyq4p3ZQmXcX7GO3ALg
	 1xeex77Zai9EHKt+LzH31fWsmS6zc6q/yuz7uUoZGltMnVGQlz9yK5nQ/qxRcQxWM9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N7cuR910ybtadeZb6AsUp1bzFWbbWjUSHnAX1NkAOrA=;
	b=C+/0XtsU7q0tpFptV5eI8CoCQeMyHSYWjdI5FLG3QhfkHJp0maJdW+lrmEiQ/a3rniPV
	 fo66szqVcL7akkaPhof0/5Jov6G6ZeLtKXLBFqrHpkln5N0pVrk95URf3bqJycM+JwamB
	 mpXbNDeJpV99Gq+Ier5Bdm8+4q1XrQdK2iu+Q6CQEt0X1SQsEnQ4jbPgEELsj8EbsxBnr
	 90alK88nPd7zYdZG061Je777eO82ZDbtYL3GF3ZEN24Y9dvC6qVINL4jB3WYS1j+MWEO4
	 USDM+v+2C7DHaOBzvPkXwmgF6XwYWFfG+9tJGwZmQajfh6LtwL6NUwHh63QIpQIHCaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5+e33Y4;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F330606A338
	for <workflows@vger.kernel.org>; Fri, 18 Dec 2026 04:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F330606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5+e33Y4
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so729200a91.1
        for <workflows@vger.kernel.org>; Thu, 17 Dec 2026 20:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566741; x=1798171541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N7cuR910ybtadeZb6AsUp1bzFWbbWjUSHnAX1NkAOrA=;
        b=i5+e33Y4XQ+NevLaXLjLvqVJWmYKrdgyDAQfpB7xkkFHQ7CaTTqmBgbgrHY9zM0oij
         oAbe2G36MztR8sJnRVLQuZ703DdICnMihAbMVD9YxrANNv+fuvuxrtZ7pt0nZxjnF6A/
         YUb5tWFL8iKUZfBr83XBSBgu1QUulRLCMXmJX8snio0+uaDF4zvd6EzTQLeFJJUw2L7w
         qmod0v5/mUgRiu1hU4ftYeHFekeon7MGaOcL8HElGKo4H1g6bCVh4ZK3Yd2o3d1z8w1Q
         N3jisHFeV5Cj/H/MDgNKzWXFDrQ5Nl2JqXXsm9Ba4ZZYfL+1od7BxFbd9gF5PpW0q8P6
         51Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566741; x=1798171541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N7cuR910ybtadeZb6AsUp1bzFWbbWjUSHnAX1NkAOrA=;
        b=Cl5K8lAbsAOufafbgl+VpwkX35ZIRMaxrUb1HZGfbrO5y5AxW08g8kS5zT6UoSXLDS
         9wHndJZ7103IrPzsdXzzy7G4sVKpl8M39bqtnQaZG7mLsigxjLTJy4s83RDICOayvi2O
         yaMGN0ygfxr+ZUGZQ7EN9tBVkAJA5AVXsIDC01ih7IeQK07izLXo52L30L/00KQt+bBR
         dGRx+ojSKPvxa1YVwaqQUYzAnesNx40kOLD9UzU0z5CS9X1UDzvx8Wtx+srfWiorrOkO
         657w3nLzNXQKA1kUn/qwBizp9s1LsZftUn2xVvdIY+KgMyZ8jhPiMgX36ECdMjQByCXH
         GjaA==
X-Forwarded-Encrypted: i=1; AL+hErGFf0P1UFZ/4wYB7Acbv3udhFBcP02yQ19EGt+RH3UZHDNyxL/IineShR0H3NatRYkkxWvwruy+TYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGROcTtGpJE+MpbI9ZWhcvNDosd8ItxRDAiyq8Xmeq7Xjfhghe7
	cZuJXZhwU80cmjg8+1c3ku/p0OPdIV0ULp8wYHkaP9x9Vl7wh3ueFIZai8kK0tZb
X-Gm-Gg: AZFdTZetl0hivuK62EweAD0+oxF5jQHSYC+u+maGUDO+sGpYNrVxsZbMOGAOgkKSvlT
	IOEFRUQbYTRlzBYpZtPJdyRFG8D8Hw2EWSI6Y7Y1k7zzaPQ6Hb09XJGpfZyPAttf6OugMlnlpQ6
	Zcsr7LwIKOaGSYKgsQJMzuIxe/Q7Zr6NODS8Lbh+h+QgYNRSw0VsgnVUjzYoraa72ka0i0LjXpf
	bCo+jp8cmw+2epUdv8ChmKhUzhqs++Go3ze7u+uHEZJNFufOaLRRfINsEv3k+tiKQ6xaxq3g4Ti
	AfxSx7PgwMV/9l/4ewy9Dv0IHDsns0XFeNOHcGe8D5nxJtuKuCBlHdOmIcWCHrmdAIARfRWHTj4
	K8oc95cNo/TQQKJ3VunUSqMzuIH9DCyc/kxX+d6Y9rHm2wdERnIJk3iTMvMB/E04QcAzZlgi2p6
	5cE+typ6ZezwNI3EayC/6WWIUzn+hliX1a4LufAzZ2JjHLiBa9YCnYVCmAQT0qERIIAl8vDiZ6h
	efH6yhLhWnoCV2QsXmEzYynEaGlEnBhl0EpB8rg97RmPL+Qd38IB7xVQANRo8S6Jk+aeIvR/3Bq
	0DCxs8+kxI8oryUsBhS0ce65scz8+d4zKf1t/HwxcB2blUhKW/kElQ84f5JfmK+0Jcnc74Y7pDb
	/Sr4r1vWzhUr59njaIWE4+lq556zm7rcWzZFrdTBh/cD9Kglk3i2DfDj3BzNo/iR5ZfGHvnZsTX
	VeO8+HNCmcFO17FWWL
X-Received: by 2002:a17:90b:270d:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b96f59cde0mr3103173a91.5.1797566740545;
        Thu, 17 Dec 2026 20:05:40 -0800 (PST)
Received: from suryxks ([60.243.5.195])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm9790685b3a.22.2026.12.17.20.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:05:40 -0800 (PST)
From: Surya K S <suryasuresh9876543@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Surya K S <suryasuresh9876543@gmail.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Alexander Potapenko <glider@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	kasan-dev@googlegroups.com,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] docs: kcov: fix typo in kcov.rst
Date: Fri, 18 Dec 2026 09:34:04 +0530
Message-ID: <20261218040430.20125-1-suryasuresh9876543@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Fix typo where remote coverage is misspelled as remove coverage

Signed-off-by: Surya K S <suryasuresh9876543@gmail.com>
---
 Documentation/dev-tools/kcov.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/dev-tools/kcov.rst b/Documentation/dev-tools/kcov.rst
index 1a739290c..58ff228bf 100644
--- a/Documentation/dev-tools/kcov.rst
+++ b/Documentation/dev-tools/kcov.rst
@@ -9,7 +9,7 @@ thus KCOV can capture precise coverage of a single system call.
 Note that KCOV does not aim to collect as much coverage as possible. It aims
 to collect more or less stable coverage that is a function of syscall inputs.
 To achieve this goal, it does not collect coverage in soft/hard interrupts
-(unless remove coverage collection is enabled, see below) and from some
+(unless remote coverage collection is enabled, see below) and from some
 inherently non-deterministic parts of the kernel (e.g. scheduler, locking).
 
 Besides collecting code coverage, KCOV can also collect comparison operands.
-- 
2.53.0

