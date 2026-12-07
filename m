Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637936;
	b=Sb6hSW2mcOMVD+JSz1lPGb5930MYrIamoJ5nwwQX9WNaxvskYioLKLlGLSLi+610M9Ao
	 3LCbokqzbDUnv18iAqwianwalQvK8JnZ02NwDjfIDk7Euwy3i6NxgHzU7sSaPBZzWjzBn
	 tijSxSaynNxQJJVt5h3cWxZoBQ46HRMAvH41yx4DkgyJ24/bXy1BStrXfxknqP/Vf7TlM
	 nWG0emeN32YSIw9vkV5OpBoSdvYnDUsa7CAXjCeMzykveUDS5WfizH9/UQGqkxPtUQgeM
	 LJAGyPCNXmhGqtBYcF7K+Aqg+3OwRfyE0hZAiETUy1eqhGxx1et4OEkCXiPYPQiprpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637936;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lu+cC2vgmxuyDtEtWQfgDtlFAB3CTYpyz5V1ip2v+a8=;
	b=IXjp7G2yhyc3rtUoEBfdG7P/1i9kwMfUhuj7VuIkIDfconSHTKsSBGpmEyc0NmEAIoyn
	 NMcbd2J7gsfwSNsxPnQOWkSkAql70CgwSR9J0E/8HmaX2lnZ4IA8UVBwyWzri/WieN8V+
	 FL3PJUXQVhnntEGg0WGUDBsiJ0PM5KB92lnKK7Et9WQIrZDZ2y8N8ql/nFGZd1V4C5wTv
	 OCgOK6oiDbj7L43K5Eo0EJ5+FTZ2Tj4ubD8uCPbxVIEDB7TTjYOd8Jg84zhzGmVGD5pXr
	 QQQpNCoL/RXZ6DHX6UbqrVyD1OPQ1CNcuSi+Rf4E6sq/mgLjbkzJ3WCRJvEYg6U92zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itSMyyyK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D1D606A330;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itSMyyyK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10EF21F00A13;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637936;
	bh=Lu+cC2vgmxuyDtEtWQfgDtlFAB3CTYpyz5V1ip2v+a8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=itSMyyyKYT4Sem+RQQuiWpGQFYbJqBrwpicauRoxFiuj2npS8jYc3M0k90kFf9Us/
	 /JWo0g4ma9626H3EBzm8zJ/+f1HOpcNXirNyoXgsuk/LVFsyejEvoSnJx8Tlw/BOk8
	 CI9Vjg6cvT3dRS+DD6iGdF/ZfqbBVvjiNLausKByXxMJbcYNtlI+wdegv4gQPnZyV0
	 JxoKQb9N9WXXRo1h2FwrrpVHxezRTEdnoxP+72C5/7WUeZv6VjV9N4WW3/T4kyzxRr
	 6ZRMgRKeMVg/bxUugee0+ZE906ocl6He/cNS3n7l5U05M7z8ohmJqFo9RCvfaROSDb
	 Qq1IObY+eXRzw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaVbB-00000007IwP-3b3p;
	Mon, 07 Dec 2026 11:05:33 +0100
From: Johan Hovold <johan@kernel.org>
To: Security Officers <security@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 5/6] docs: threat-model: drop stray "any"
Date: Mon,  7 Dec 2026 11:02:21 +0100
Message-ID: <20261207100222.1740894-6-johan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207100222.1740894-1-johan@kernel.org>
References: <20261207100222.1740894-1-johan@kernel.org>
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

Drop the stray "any" from "and generally [any] using any subsystem
marked as experimental...".

Signed-off-by: Johan Hovold <johan@kernel.org>
---
 Documentation/process/threat-model.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/process/threat-model.rst b/Documentation/process/threat-model.rst
index 1690cc2314b1..109af668555f 100644
--- a/Documentation/process/threat-model.rst
+++ b/Documentation/process/threat-model.rst
@@ -146,9 +146,8 @@ The following classes of problems are not considered vulnerabilities:
   * issues affecting drivers exposed under CONFIG_STAGING, as well as features
     marked EXPERIMENTAL in the configuration.
 
-  * loading of explicitly insecure/broken/staging modules, and generally any
-    using any subsystem marked as experimental or not intended for production
-    use.
+  * loading of explicitly insecure/broken/staging modules, and generally using
+    any subsystem marked as experimental or not intended for production use.
 
   * running out-of-tree modules or unofficial kernel forks; these should be
     reported to the relevant vendor.
-- 
2.56.1

