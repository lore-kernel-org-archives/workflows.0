Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884448;
	b=SUK+bwV6ATmezUEibHqAtFG+oP/bd5BRMeIUmjJR/RmHXVx7rtEUxVAmEFbfzjrrd1nk
	 33bvFfY6flfe6PUx53mBsLZFiKtufLaGVwHkjb9d8DoOtD3UfC4z4zrfgfdjanf2ls4mq
	 Gh8HcaNge8W+cS3rlB/vNkARiyJR1AGO/yFTTXHqZ6EzG2+StXyuqa0sQ822j5GZ8SF4c
	 4s3ZBBJ6TnqU2kmRiIsB3wlyk6OVTrVXKDgcDN2Zo+PqrU2CG00Ilk+Xv4CUF243gihkV
	 Bbug3PUGIBXFBIgnpURZ1D2kMgW4ixlysWp12ApUl6+MA38sTRMAzBCbOsLjkJHUOJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884448;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bNoIoqKMW4BY2y54nKBsBlBuuhlR8JWCJItRpDN/LNs=;
	b=06AlNL5sNCvH+oRnWW/KfdA5aMw7ZDuBv72Pp9v0+LdGMz1O4hNPpb+WYzgYoIJ8XNor
	 UbVLailVt1DznEwu2uhHlcimxnePoWznVpAaFECS57MDrEZkI/GCOeDcbSKAZc7RPvnjk
	 1SzzYM03euapCS9fVjUcMUTRaJsYzzDxViWR+N34TfiIKEu6YPLpFjWkv8P8fSZaYmRVy
	 1oNhRza5Ky0I+uDGeFARp0JEYRZE5wHQppEevlyax7KHQm4X7xalQO2CDGkCgMkBK3PO8
	 fnIUjJZb2CvvRDltQrnzeu5UNvGkxz0R/1jrKFH5fGqHCI6dgGbsrHFHRwq5hMGdHYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QIZhMnlh;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAD2606A330;
	Thu, 10 Dec 2026 06:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEAD2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QIZhMnlh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=bN
	oIoqKMW4BY2y54nKBsBlBuuhlR8JWCJItRpDN/LNs=; b=QIZhMnlhVCygo/wH8Y
	f9xARdy0BGPRkdF47L022QsF1ynxrXRmKYFr221G8YnQcyYeqsiSwbAE6GXB/zoI
	ys8X4ok9WJOVSr+GTmhtPymeNGY93wE+v64ELtcriWQmgGKB89URevLNQlg4pDjB
	Tr3ohjRHkE2tnjkf4nzXB7K5c=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnrxqfRxprc81yMw--.12956S2;
	Thu, 10 Dec 2026 14:33:04 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: dwaipayanray1@gmail.com,
	lukas.bulwahn@gmail.com,
	corbet@lwn.net
Cc: joe@perches.com,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Hans Zhang <18255117159@163.com>,
	Nianlei Jiang <nl@viewing.cc>
Subject: [PATCH] checkpatch: fix documented location of the BIT() macro
Date: Thu, 10 Dec 2026 14:32:56 +0800
Message-ID: <20261210063256.1832615-1-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDnrxqfRxprc81yMw--.12956S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKF18Cr1UAw18tw1fJF4xWFg_yoW8JrW8pF
	WkZFySyF98Gry3G34xt3W2gFy7A34kWF4jgFy0gF1YgFn8X3ZavFyakr4Yga1xXryrCa17
	ZF1F9F1Ygay0vFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piGjg7UUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6wBb-msaR6Ah2QAA3g

Since commit 3945ff37d2f48 ("linux/bits.h: Extract common header for
vDSO"), the BIT() macro is defined in include/vdso/bits.h rather than
include/linux/bits.h, and its definition uses UL(1) instead of 1UL.

Update the BIT_MACRO entry in checkpatch.rst to reference the correct
header and the current definition.

Co-developed-by: Nianlei Jiang <nl@viewing.cc>
Signed-off-by: Nianlei Jiang <nl@viewing.cc>
Signed-off-by: Hans Zhang <18255117159@163.com>
---
 Documentation/dev-tools/checkpatch.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/dev-tools/checkpatch.rst b/Documentation/dev-tools/checkpatch.rst
index 6139a08c34cd8..f8813ba7dbbf3 100644
--- a/Documentation/dev-tools/checkpatch.rst
+++ b/Documentation/dev-tools/checkpatch.rst
@@ -794,9 +794,9 @@ Macros, Attributes and Symbols
 
   **BIT_MACRO**
     Defines like: 1 << <digit> could be BIT(digit).
-    The BIT() macro is defined via include/linux/bits.h::
+    The BIT() macro is defined via include/vdso/bits.h::
 
-      #define BIT(nr)         (1UL << (nr))
+      #define BIT(nr)         (UL(1) << (nr))
 
   **CONST_READ_MOSTLY**
     When a variable is tagged with the __read_mostly annotation, it is a
-- 
2.43.0

