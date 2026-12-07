Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637936;
	b=bfVpn48ePJCXoP+THBiStN6Ha6ZvuBiJrCGfQxJeZfXuaKqVN3C+l24F0E4RmajcVGJh
	 danhYQNO1kxIIR0uy+w98ZYnnO16c0seIPghhwk8cRBWCB1EI7ySx49RL8Gdzf0Ax9I19
	 NK6Fd/JGrdowgZHGvVuV6xCrDjXUJNUBld6t9nJd7lF7SF3bnPm2KSgzDpgDoF+EK16Ck
	 3v7+XtdogX5AKThbUe7lqXe4uNyAqB8a3s9NOJKmk8giYSpshLFnpkOIhSd2swDiTsHCk
	 Nq4m+4sX4TpEdBLiL/odqOfDVXAWJ4JDdEXUwPxS0wm4b/Bf6Ir300rJtYJpfzh4rgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637936;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2/NRM4jgFCp9McHxhemlMR8Eox21Ap4kuSuahE/cAZw=;
	b=mlPqz8q1EikBFr8ShRlDqIPe393vSvhGKxlhHjH8wmLjZgWwIs0Z978H7IiLNLT2Cg3K
	 y9u04UGZKsZrLZMiHvkTJttbGcDmsM3j5u8gXwcowAAXlTse2sxJ5AAwcDuAnFSx89U0Z
	 Ul9WxMCNEhV0Yt3gRV6JzUg+cY2gjHN0sxNAkams8bocRSY4vBWL7UGeELG0q5tkiLpBK
	 IFjviMrmt8MORpyB1y/djfy6h93uYjoFKi5JSoJTMEhytoVmN3OGFhMI/A34sVbGq/gaw
	 72PRB+HUs5zPKi7CbT6mewMZWvSe+t8KBt72MzzBBMdjuzdyygdZ8j2fG35OFN1npyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLiRayY6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2C2606A680;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLiRayY6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21C3A1F00A1A;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637936;
	bh=2/NRM4jgFCp9McHxhemlMR8Eox21Ap4kuSuahE/cAZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GLiRayY6ptMAVwwcjMu59T7k93X/5+ViTieFfgi4nPOVVv1jyPRX0Fm+bbuIOfI6d
	 1gP5hgg4cU1aCKCu2BfAxS2IjymjlC376T3suKS0FtnkNmybelPqgBNTDsoj5XQFxo
	 KySn7NdmN6vZ7pFFDnG1UmVxj3zE4vgYot4iUuMdgyd1g+2nukAFkTfZi2Wt9n5EF+
	 DmOiL8+ublQ6IxvlNO0TCzUEakPHeLzmmjTRFZUl/wjpSMNfZZe4bk5+igIKmvHJbg
	 8WevSTvRIM5xyJs0ffIbi/F3g27GUQMn2pC5g+DCMEMs4wA3BUxhEzCNak4/K/mHt7
	 RUAfJRAEa8QrQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaVbB-00000007IwL-3TjJ;
	Mon, 07 Dec 2026 11:05:33 +0100
From: Johan Hovold <johan@kernel.org>
To: Security Officers <security@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 3/6] docs: threat-model: fix CAP_NET_ADMIN conjunctions
Date: Mon,  7 Dec 2026 11:02:19 +0100
Message-ID: <20261207100222.1740894-4-johan@kernel.org>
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

Users not having CAP_NET_ADMIN may not alter the network configuration,
*nor* may they intercept or spoof network communications from other
users or systems.

Fix the grammar by adding the missing "nor" and replacing the existing
"nor" with "or".

Signed-off-by: Johan Hovold <johan@kernel.org>
---
 Documentation/process/threat-model.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/process/threat-model.rst b/Documentation/process/threat-model.rst
index a55e7c1c1196..74fa17f7b411 100644
--- a/Documentation/process/threat-model.rst
+++ b/Documentation/process/threat-model.rst
@@ -69,8 +69,8 @@ on common processors featuring privilege levels and memory management units:
     affect the system's availability (shutdown, reboot, panic, hang, or making
     the system unresponsive via unbounded resource exhaustion).
   * users not having the ``CAP_NET_ADMIN`` capability may not alter the network
-    configuration, intercept nor spoof network communications from other users
-    nor systems.
+    configuration, nor intercept or spoof network communications from other
+    users or systems.
   * users not having ``CAP_SYS_PTRACE`` may not observe other users' processes
     activities.
 
-- 
2.56.1

