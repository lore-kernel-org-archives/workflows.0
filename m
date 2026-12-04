Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426827;
	b=gpWeSrlO7ZWWKMSqcI8hsR1d4mnVlupQEkEjtm3YvJEG8fOXqMuhGHq55KQEkABl3opu
	 jffurDEifs0nempvBMT+imTFQ982CDXpGbz8NZ8cOQkEdigy50IrCESMR+bmb8dAAtajy
	 4o6A0jw2z7uaRFd6aUx7x2OuuajhyZ52H6Xhyx7k+CBYVPPvMZ20sebuTX2dkE7ZFpqj7
	 CUZAeVNYdVDHfaBlH2Glyo7DBc1PaIaLboWRx8UkcCiI+vUYcPM/IGmdsUiqqnZrpNxXl
	 Ja8hSIe5qZNwXfaQNWwdQEID0dDt+pFcJxUvhG/+ABbnLBbREMCohcN34XOdkuzMEFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426827;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=UWTLBp80hKJZSFPLkAteTMTxRtjFd4JHg9E6UlBjtwg=;
	b=XHNdZU3fnoGsMB0EU4HWC5ifYyzT6Y/xgpngdLtHzU+jdiZe8Sy8wV6eBVdug1uHt142
	 KkwX4R6WZSidIRtkcDY2gkkNu9YkK9pu3nW+tNS7lY2y1u0SI/pPIe1GwfynxXNxiEyTx
	 cI66UhdjkgO+mXmV1ctLn3z2eYY007PjuWu9ePhYeR1BS/WcnqZXfYE+zmL+4qb9IrPE9
	 ndze5nR/mpGaeQUTktbWML/1NtzdDFILKdZGOzFqkj7FSgL6thpCXnQbdAEiPxa1tmG19
	 /4uYrp9cQpez6fhdFRzrP4VoekTWbLBlMqNa4k+FYNj8jfoUrlEXTGxrGpmDJGu41yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P98OazdZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F03A606A322;
	Fri,  4 Dec 2026 23:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P98OazdZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75E191F0093B;
	Fri,  4 Dec 2026 23:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796426827;
	bh=UWTLBp80hKJZSFPLkAteTMTxRtjFd4JHg9E6UlBjtwg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P98OazdZ1SlAa6kCnz9v13nXG3QGWD0f/ZnHXXoU5Ym8H7LXl1ZXl72aFXGwmgru0
	 aEiIWksRjpRK4umJX5S3AIGtfQyu6+WZNkkdq9WWEVSUYq5/0aQwWCD8Q92QaFKMbB
	 oSOVwn80WbVjCMTuZw1gDvNeLghCLMDFt8NUQ/vw=
Date: Sat, 5 Dec 2026 08:27:04 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Srinivas Eeda <srinivas.eeda@oracle.com>, gregkh@linuxfoundation.org
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	Carlos Bilbao <carlos.bilbao@kernel.org>,
	Avadhut Naik <avadhut.naik@amd.com>, Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>,
	Todd Vierling <todd.vierling@oracle.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Will Deacon <will@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] Documentation: embargoed-hardware-issues: remove Konrad from
 the document
Message-ID: <2026120528-operation-hangout-e1fd@gregkh>
References: <20261204210253.215808-1-srinivas.eeda@oracle.com>
 <2026120508-duh-stole-5364@gregkh>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2026120508-duh-stole-5364@gregkh>

From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

Konrad is no longer at Oracle, so remove him from the embargoed hardware
document until someone else with kernel experience can be added from the
company.

Reported-by: Srinivas Eeda <srinivas.eeda@oracle.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 Documentation/process/embargoed-hardware-issues.rst           | 2 +-
 .../translations/pt_BR/process/embargoed-hardware-issues.rst  | 4 ++--
 .../translations/sp_SP/process/embargoed-hardware-issues.rst  | 2 +-
 .../translations/zh_CN/process/embargoed-hardware-issues.rst  | 2 +-
 .../translations/zh_TW/process/embargoed-hardware-issues.rst  | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/Documentation/process/embargoed-hardware-issues.rst b/Documentation/process/embargoed-hardware-issues.rst
index 2c244a6d1463..70141a35336e 100644
--- a/Documentation/process/embargoed-hardware-issues.rst
+++ b/Documentation/process/embargoed-hardware-issues.rst
@@ -302,7 +302,7 @@ an involved disclosed party. The current ambassadors list:
 
   Canonical	John Johansen <john.johansen@canonical.com>
   Debian	Ben Hutchings <ben@decadent.org.uk>
-  Oracle	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
+  Oracle
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
diff --git a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
index ae1fda0880cc..e4db834162db 100644
--- a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
@@ -306,7 +306,7 @@ A lista atual de embaixadores:
 
   Canonical     John Johansen <john.johansen@canonical.com>
   Debian        Ben Hutchings <ben@decadent.org.uk>
-  Oracle        Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
+  Oracle
   Red Hat       Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE          Jiri Kosina <jkosina@suse.cz>
 
@@ -359,4 +359,4 @@ adiciona à lista. Após a inscrição, o assinante receberá e-mails da lista d
 e-mail que são assinados com a chave PGP da lista ou com o certificado S/MIME
 da lista. O cliente de e-mail do assinante pode extrair a chave PGP ou o
 certificado S/MIME da assinatura para que o assinante possa enviar e-mails
-criptografados para a lista.
\ No newline at end of file
+criptografados para a lista.
diff --git a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst
index 7d4d694967c7..8625f8b019db 100644
--- a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst
@@ -281,7 +281,7 @@ revelada involucrada. La lista de embajadores actuales:
 
   Canonical	John Johansen <john.johansen@canonical.com>
   Debian	Ben Hutchings <ben@decadent.org.uk>
-  Oracle	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
+  Oracle
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
diff --git a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst
index c90ecb557811..edbb10a65fdf 100644
--- a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst
@@ -185,7 +185,7 @@ CVE分配
 
   Canonical	John Johansen <john.johansen@canonical.com>
   Debian	Ben Hutchings <ben@decadent.org.uk>
-  Oracle	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
+  Oracle
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
diff --git a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
index 611247c816f4..a16e05d9800c 100644
--- a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
@@ -222,7 +222,7 @@ CVE分配
 
   Canonical	John Johansen <john.johansen@canonical.com>
   Debian	Ben Hutchings <ben@decadent.org.uk>
-  Oracle	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
+  Oracle
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
-- 
2.56.1

