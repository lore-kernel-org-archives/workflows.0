Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637936;
	b=VLdX85m2TyKdtpuLARPRF9OZ43qvEnctCBuoHrmwykqQYo3O8Y8y5EttqBDsmAX+YZuq
	 si4Kj1s1byKfbu9z/J82uXt7HTI9O59xxG/KQyj6FPDaE5iGwZxMDSwljyK8bmXFM7Hbv
	 73G4OV4bnjVdq8axb2AlMPXveuwKk7DyP5wkiBHss80lxmgwOLRm/Nb8i1+h4OruKbDu6
	 qd+QAhBzWBdf4yhx83D4wsRjIkZyQ6J8OB1X8KrDXf6ZZa45PaLvEAcyiC886aJB2jmIG
	 GUhNSM2FVrKGPxHugbqnaNdcdSBoIk0sz7mqyGG3ibRW6NjNqAcx5D05FiXEA8Q99iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637936;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D9+W3n6HVz7EbdQW/UwJH5LZQh6EfQloGLd6zqVmgkQ=;
	b=s6L6GA8/utn69Jv7oTMy8kBEYNqKKY3wfSDnAeXqes2HwIe1pMfoi2YJisX3V4+IocsK
	 TAh2bVC2J7HAto9Za7lVEFy441HfH1hpfv8xCt+QNdO5Wm2GI1fxXQaA5PwSjoIo7DN+v
	 AxopCjNABmzmZVyvCUcIwSjll9/7JtZc3nmjFDb2jb7bbVMJXgvbciJYGpkj1VwdNftZ3
	 aD3bU8eiS33vlzioFJAPrNI8CiQslVA/8SNi1affaNTPuoFOhgORgsj2Zfli1QCRCEiA5
	 1obz8QURIS1ePMeo2i8SzYn+4hJwGi3auSLIPvirqhDJHT3JdwfpSx3sv9vGpOPuYGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEKDcjOq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82009606A31D;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEKDcjOq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19C141F00A17;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637936;
	bh=D9+W3n6HVz7EbdQW/UwJH5LZQh6EfQloGLd6zqVmgkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UEKDcjOqBlMhKVttNbUmRJ6olEUcJc6xxaMSMNSDzgKGs9gOEverRkltReqbZ6N5v
	 e6FOejLjU1ZrY44owYdUoce/2vukAzm7jLxoc0A91Bu1StFfd/rNUe+fLu4jG6sTp/
	 djHW3ssPDWoi9h1BjR6NDZF97WBtmhgtN7Rj9IYgav+hEQTutXY0/jSzS8mGbXISxc
	 Q7cHV/xSLdz6X9NocWfyIkiVfRuSKCPglEWSWuLBAubXmyO32QlZH03d9uyQuOwWkI
	 +ULb/6Su0st8zqf8arnSwVdNc6uGDMUxuzSmj8zN5b+//4sNwhGdrBHS99i4sa2dwO
	 NTlM7rs5NabQw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaVbB-00000007IwR-3ekT;
	Mon, 07 Dec 2026 11:05:33 +0100
From: Johan Hovold <johan@kernel.org>
To: Security Officers <security@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6/6] docs: threat-model: clean up use of "e.g." and "etc."
Date: Mon,  7 Dec 2026 11:02:22 +0100
Message-ID: <20261207100222.1740894-7-johan@kernel.org>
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

Drop comma after the few instances of "e.g." that have it; add a comma
before "etc."; and add missing periods after "etc." for consistency.

Signed-off-by: Johan Hovold <johan@kernel.org>
---
 Documentation/process/threat-model.rst | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/Documentation/process/threat-model.rst b/Documentation/process/threat-model.rst
index 109af668555f..9ac9500dba3e 100644
--- a/Documentation/process/threat-model.rst
+++ b/Documentation/process/threat-model.rst
@@ -24,10 +24,10 @@ The kernel assumes that the underlying hardware behaves according to its
 specifications. This includes the integrity of the CPU's instruction set, the
 transparency of the branch prediction unit and the cache units, the consistency
 of the Memory Management Unit (MMU), the isolation of DMA-capable peripherals
-(e.g., via IOMMU), state transitions in controllers, ranges of values read from
+(e.g. via IOMMU), state transitions in controllers, ranges of values read from
 registers, the respect of documented hardware limitations, etc.
 
-When hardware fails to maintain its specified isolation (e.g., CPU bugs,
+When hardware fails to maintain its specified isolation (e.g. CPU bugs,
 side-channels, hardware response to unexpected inputs), the kernel will usually
 attempt to implement reasonable mitigations. These are best-effort measures
 intended to reduce the attack surface or elevate the cost of an attack within
@@ -39,7 +39,7 @@ who is able to grant or deny various types of permissions that may affect how
 users benefit from available resources, or the level of confidentiality of
 their activities. Administrators may also delegate all or part of their own
 permissions to some users, particularly via capabilities but not only. All this
-is performed via configuration (sysctl, file-system permissions etc).
+is performed via configuration (sysctl, file-system permissions, etc.).
 
 The Linux Kernel applies a certain collection of default settings that match
 its threat model. Distros have their own threat model and will come with their
@@ -139,7 +139,7 @@ The following classes of problems are not considered vulnerabilities:
     protections or mitigations. Example: write access to procfs or debugfs.
 
   * issues triggered only when using features intended for development or
-    debugging (e.g., LOCKDEP, KASAN, FAULT_INJECTION): these features are known
+    debugging (e.g. LOCKDEP, KASAN, FAULT_INJECTION): these features are known
     to introduce overhead and potential instability and are not intended for
     production use.
 
@@ -162,7 +162,7 @@ The following classes of problems are not considered vulnerabilities:
   * actions performed in user namespace that do not bypass the restrictions
     imposed to the initial user (e.g. ptrace usage, signal delivery, resource
     usage, access to FS/device/sysctl/memory, network binding, system/network
-    configuration etc).
+    configuration, etc.).
 
   * anything performed by the root user in the initial namespace (e.g. kernel
     oops when writing to a privileged device).
@@ -171,7 +171,7 @@ The following classes of problems are not considered vulnerabilities:
 
   This covers theoretical/probabilistic attacks that rely on laboratory
   conditions with zero system noise, or those requiring an unrealistic number
-  of attempts (e.g., billions of trials) that would be detected by standard
+  of attempts (e.g. billions of trials) that would be detected by standard
   system monitoring long before success, such as:
 
   * prediction of random numbers that only works in a totally silent
@@ -247,7 +247,7 @@ The following classes of problems are not considered vulnerabilities:
 * **Physical access**:
 
   Issues that require physical access to the machine, hardware modification, or
-  the use of specialized hardware (e.g., logic analyzers, DMA-attack tools over
+  the use of specialized hardware (e.g. logic analyzers, DMA-attack tools over
   PCI-E/Thunderbolt) are out of scope unless the system is explicitly
   configured with technologies meant to defend against such attacks
   (e.g. IOMMU).
-- 
2.56.1

