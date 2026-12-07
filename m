Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637936;
	b=o2LiHy7gOOOIqz9fdcfJLokAzaoZiVcu1Zz9xN4TLEh7bCEHyQPE7VaWpuM4aMul7hO1
	 vcG9YsPt7z0olzMKuNhvuLEybSjt75KZN5yKYzLwWFtxVVBPA1feWQlb/yXrSxObvQXAR
	 w5nju0W1ftnIxvkaYDI5GEMNKSj0TgiMXsRAEy5+VdHyez0H6gHBJ7wEF1bwFV1ZzYLxC
	 ul2WJrXY9gHvL5P5T9BwJ8dll7+IkxtbhdoX/lXXmEJaDQQyMG8ELf4PE2Onj6+Y+pg+q
	 ZS+pHv6Xcrp2KkAB4KeJ/67NF57R4clv+XVsa32VStsfzcu6xV6mdAOmVArrYymawWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637936;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vheKQ/kYjY/IKlch+HC3LjG77/YdkXYeoXlGrY81wkI=;
	b=Whj8CDYQossGZPqme/xTwa+vmQLMa8Xz0F8f+nIkGsZPdJ3h8sJhGTxfn3S/UU2RhHAM
	 h6cl89D+nahYsfLUjHF1Dh9a/Ot8lzc77PlGtDkaSW8tVWG2kYcZvhWkLIH9hXb4fbGXa
	 PMmrWvXaY1CGThB3WWJ4ccCZpwYQXQmAwWIaCdV0wsaKtrrHtnWGWC+oDHmYr6OYCNoso
	 +mn24wD1pU93057zRLMMVn4oxGBFk6Y7sdI54b/mIKhH92eldNXMKkGCo43jXEIQDlXGD
	 0B3LJ5Wa1717HxmGdA6XMBkhaSgLPj5YhLDVy3MAe18ZGcLMTCa2dSbo67LRPElpa8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pa1i++yg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D67606A333;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pa1i++yg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 103501F00A12;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637936;
	bh=vheKQ/kYjY/IKlch+HC3LjG77/YdkXYeoXlGrY81wkI=;
	h=From:To:Cc:Subject:Date;
	b=Pa1i++yghNKqPgPNWSzQF4RDfbGAjZXqz/eXWEOMp9Sc3L9LPaXvW0zR5e+sJMQFo
	 dxtCZiPPhDfmdJ57wdOaoRA2ziZXbc+A+s28uxWlZUzstV4RMxsQy2xjIoffpCuZVm
	 f+jWAz+PCulmwuvc2PmxJbcYAAn4rBcpH6aqGfgz5X3JxL1shGaM3grl9ZrSrf7AIj
	 TExu0CHq09ciFRTTo5lyRdlT6OkXRDtcY/mirOl6Uw0LAe/FgOBEpT24Hf0JN6KUp1
	 udJO4FaHEGFpbeKEOu9rhECbc9n++1L4wMX5ztcLomwzylkaUYKTAR2Soasi/zp1mS
	 YW4312a99cqog==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaVbB-00000007IwE-3FFU;
	Mon, 07 Dec 2026 11:05:33 +0100
From: Johan Hovold <johan@kernel.org>
To: Security Officers <security@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 0/6] docs: security-bugs: fixes and cleanups
Date: Mon,  7 Dec 2026 11:02:16 +0100
Message-ID: <20261207100222.1740894-1-johan@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Here are some language fixes and cleanups for security-bugs.rst and
threat-model.rst.

Johan


Johan Hovold (6):
  docs: security-bugs: use "CC" as verb
  docs: security-bugs: clean up use of "e.g." and "etc."
  docs: threat-model: fix CAP_NET_ADMIN conjunctions
  docs: threat-model: fix "process" typo
  docs: threat-model: drop stray "any"
  docs: threat-model: clean up use of "e.g." and "etc."

 Documentation/process/security-bugs.rst | 26 ++++++++++++-------------
 Documentation/process/threat-model.rst  | 25 ++++++++++++------------
 2 files changed, 25 insertions(+), 26 deletions(-)

-- 
2.56.1

